# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

inherit go-module shell-completion

DESCRIPTION="Official command line tool to interact with Gitea servers"
HOMEPAGE="https://gitea.com/gitea/cli/"

SRC_URI="
	https://gitea.com/gitea/cli/archive/v${PV}.tar.gz
		-> ${P}.gitea.tar.gz
	https://downloads.stephanedewit.be/gentoo/dist/${P}-vendor.tar.xz
"
S="${WORKDIR}/cli"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	>=dev-lang/go-1.27.0:=
"

DOCS=( README.md )

src_compile() {
	ego build \
		-ldflags "-X gitea.dev/cli/internal/version.Version=${PV}" \
		-o gt ./cmd/gt

	# Man pages and shell completions
	SOURCE_DATE_EPOCH=0 TZ=UTC ego run ./tools/cli-docs --out docs/generated
}

src_test() {
	ego test ./...
}

src_install() {
	dobin gt
	doman docs/generated/man/*.1
	newbashcomp docs/generated/completion/gt.bash gt
	dozshcomp docs/generated/completion/_gt
	dofishcomp docs/generated/completion/gt.fish
	einstalldocs
}

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsForQt5.extra-cmake-modules: fix for strictDeps
Date: Sat, 25 Jan 2025 23:48:04 +0000
Message-ID: <376831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376831
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix ECM use in strictDeps builds (#178468), some changes are required.

1. New preConfigure hook to inform CMake about the existence of the package

Since extra-cmake-modules is put in nativeBuildInputs, it is not picked up correctly if strictDeps is true. Pass `-DECM_DIR=@out@/share/ECM/cmake` to fix it.

2. Bash is added as runtime dependency for some scripts (`share/ECM/kde-modules/kde-git-commit-hooks/{clang-format.sh,pre-commit.in}`)

## Things done

- Built on platform(s)
  - [x] x86_64-linux. Cross build is not relevant since ECM always goes in native inputs.
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of ~all~ some packages that depend on this change, just my usual reviews and update work. I have this patched for about two months already.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376831
base-commit: 66a80f5e4c914603d4849bd87aaff5d507d74f39

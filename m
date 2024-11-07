From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] Revert "haskellPackages: update stackage and hackage"
Date: Thu, 07 Nov 2024 12:24:08 +0000
Message-ID: <354218.patch.fbc273283659@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/fbc27328365966d012c08ea097674718d4ea588a
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md   |    4 +-
 pkgs/applications/editors/yi/wrapper.nix      |   28 -
 pkgs/by-name/oa/oama/package.nix              |    9 +-
 pkgs/data/misc/hackage/pin.json               |    8 +-
 pkgs/development/compilers/ghc/head.nix       |    6 +-
 .../haskell-modules/configuration-common.nix  |   76 +-
 .../haskell-modules/configuration-darwin.nix  |    4 -
 .../configuration-ghc-9.10.x.nix              |    4 +-
 .../configuration-ghc-9.8.x.nix               |   11 +-
 .../configuration-hackage2nix/broken.yaml     |   14 +-
 .../configuration-hackage2nix/main.yaml       |    7 +-
 .../configuration-hackage2nix/stackage.yaml   |   79 +-
 .../transitive-broken.yaml                    |   29 +-
 .../haskell-modules/configuration-nix.nix     |   37 +-
 .../haskell-modules/hackage-packages.nix      | 2783 +++++++----------
 .../password-3.0.4.0-scrypt-conditional.patch |   21 -
 .../tools/haskell/hadrian/make-hadrian.nix    |    3 -
 pkgs/tools/networking/mailctl/default.nix     |   97 +
 pkgs/top-level/aliases.nix                    |    1 +
 pkgs/top-level/all-packages.nix               |    3 -
 pkgs/top-level/release-haskell.nix            |    7 +-
 21 files changed, 1317 insertions(+), 1914 deletions(-)
 delete mode 100644 pkgs/applications/editors/yi/wrapper.nix
 delete mode 100644 pkgs/development/haskell-modules/patches/password-3.0.4.0-scrypt-conditional.patch
 create mode 100644 pkgs/tools/networking/mailctl/default.nix

[nixlore: this patch is 268739 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
diff --git a/pkgs/applications/editors/yi/wrapper.nix b/pkgs/applications/editors/yi/wrapper.nix
diff --git a/pkgs/by-name/oa/oama/package.nix b/pkgs/by-name/oa/oama/package.nix
diff --git a/pkgs/data/misc/hackage/pin.json b/pkgs/data/misc/hackage/pin.json
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/development/haskell-modules/patches/password-3.0.4.0-scrypt-conditional.patch b/pkgs/development/haskell-modules/patches/password-3.0.4.0-scrypt-conditional.patch
diff --git a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
diff --git a/pkgs/tools/networking/mailctl/default.nix b/pkgs/tools/networking/mailctl/default.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fbc27328365966d012c08ea097674718d4ea588a.patch

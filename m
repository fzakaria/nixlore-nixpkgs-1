From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers/scripts/haskell/regenerate-hackage-packages.sh: run nixfmt without --fast as well
Date: Sun, 06 Apr 2025 09:41:42 +0000
Message-ID: <396521.patch.c1e7bdadb041@nixpkgs.nixlore.dev>
In-Reply-To: <396521@nixpkgs.nixlore.dev>
References: <396521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396521/commits/c1e7bdadb04110ace5edc86be53e825b08cf4f15
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/haskell/regenerate-hackage-packages.sh      | 2 +-
 .../configuration-hackage2nix/transitive-broken.yaml            | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix           | 1 -
 3 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
index 2f8d7ec3cbcf..e7652540ab8b 100755
--- a/maintainers/scripts/haskell/regenerate-hackage-packages.sh
+++ b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
@@ -89,7 +89,6 @@ compiler_config="$(nix-build -A haskellPackages.cabal2nix-unstable.compilerConfi
 
 echo "Running hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix …"
 run_hackage2nix
-nixfmt pkgs/development/haskell-modules/hackage-packages.nix
 
 if [[ "$REGENERATE_TRANSITIVE" -eq 1 ]]; then
 
@@ -103,6 +102,7 @@ run_hackage2nix
 
 fi
 
+nixfmt pkgs/development/haskell-modules/hackage-packages.nix
 
 if [[ "$DO_COMMIT" -eq 1 ]]; then
 git add pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 43edcf60d6f4..35ed7cc9536d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1578,7 +1578,6 @@ dont-distribute-packages:
  - haskell-docs
  - haskell-eigen-util
  - haskell-ftp
- - haskell-language-server
  - haskell-lsp
  - haskell-lsp-client
  - haskell-pdf-presenter
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index cf386b296546..694bff171344 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -304443,7 +304443,6 @@ self: {
       doHaddock = false;
       description = "LSP server for GHC";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.maralorn ];
     }
   ) { };

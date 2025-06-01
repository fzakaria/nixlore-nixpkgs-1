From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] elmPackages.elm-pages: fix build
Date: Sun, 01 Jun 2025 21:38:46 +0000
Message-ID: <413046.patch.ca9718648479@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/ca971864847951c85a7daa307296a55e33124db2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/elm/packages/node/elm-pages/default.nix       | 6 +++---
 .../compilers/elm/packages/node/generate-node-packages.sh   | 2 +-
 .../compilers/elm/packages/node/node-packages.nix           | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix b/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix
index 45d9079105fa..5cff788322d5 100644
--- a/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix
+++ b/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix
@@ -13,12 +13,12 @@ let
         pkgs.buildGoModule (
           args
           // rec {
-            version = "0.21.5";
+            version = "0.24.2";
             src = pkgs.fetchFromGitHub {
               owner = "evanw";
               repo = "esbuild";
               rev = "v${version}";
-              hash = "sha256-FpvXWIlt67G8w3pBKZo/mcp57LunxDmRUaCU/Ne89B8=";
+              hash = "sha256-XVZNHPMl03hpGHgoaViWWj8eMDZBKDb7BfOrPGlVqEM=";
             };
             vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
           }
@@ -34,7 +34,7 @@ nodePkgs."elm-pages".overrideAttrs (old: {
   ];
 
   preRebuild = ''
-    sed -i 's/"esbuild": "0\.19\.12"/"esbuild": "0.21.5"/' package.json
+    sed -i 's/"esbuild": "0\.23\.1"/"esbuild": "0.24.2"/' package.json
   '';
 
   # can't use `patches = [ <patch_file> ]` with a nodePkgs derivation;
diff --git a/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh
index 8a326b6fc5ba..8edd8d66d5a1 100755
--- a/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh
+++ b/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh
@@ -11,4 +11,4 @@ $(nix-build $ROOT -A nodePackages.node2nix --no-out-link)/bin/node2nix \
     -c node-composition.nix \
     --no-copy-node-env -e ../../../../node-packages/node-env.nix
 # well, elm-pages requires two different version of esbuild so we twist it's wrist to only use one
-sed -i 's/sources."esbuild-0.19.12"/sources."esbuild-0.21.5"/' node-packages.nix
+sed -i 's/sources."esbuild-0.23.1"/sources."esbuild-0.24.2"/' node-packages.nix
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.nix b/pkgs/development/compilers/elm/packages/node/node-packages.nix
index a70ea93618cf..a8bf84da4ef0 100644
--- a/pkgs/development/compilers/elm/packages/node/node-packages.nix
+++ b/pkgs/development/compilers/elm/packages/node/node-packages.nix
@@ -19157,7 +19157,7 @@ in
         sources."tsx-4.19.2"
         // {
           dependencies = [
-            sources."esbuild-0.23.1"
+            sources."esbuild-0.24.2"
           ];
         }
       )

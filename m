From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] elmPackages.elm-verify-examples: remove unused dependency esbuild
Date: Sun, 01 Jun 2025 21:38:48 +0000
Message-ID: <413046.patch.46919f572c5a@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/46919f572c5aec8d1cfa286bcf427e0a4085c3ef
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/elm/packages/node/default.nix   | 45 +++++--------------
 1 file changed, 10 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
index 27a3b357095d..12fb7cc1b56f 100644
--- a/pkgs/development/compilers/elm/packages/node/default.nix
+++ b/pkgs/development/compilers/elm/packages/node/default.nix
@@ -12,25 +12,6 @@ let
     inherit pkgs nodejs;
     inherit (pkgs.stdenv.hostPlatform) system;
   };
-  ESBUILD_BINARY_PATH = lib.getExe (
-    pkgs.esbuild.override {
-      buildGoModule =
-        args:
-        pkgs.buildGoModule (
-          args
-          // rec {
-            version = "0.20.2";
-            src = pkgs.fetchFromGitHub {
-              owner = "evanw";
-              repo = "esbuild";
-              rev = "v${version}";
-              hash = "sha256-h/Vqwax4B4nehRP9TaYbdixAZdb1hx373dNxNHvDrtY=";
-            };
-            vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-          }
-        );
-    }
-  );
 in
 with self;
 with elmLib;
@@ -43,23 +24,17 @@ with elmLib;
     elm-git-install
     ;
 
-  elm-verify-examples =
-    let
-      patched = nodePkgs.elm-verify-examples // {
-        meta =
-          with lib;
-          nodePkgs.elm-verify-examples.meta
-          // {
-            description = "Verify examples in your docs";
-            homepage = "https://github.com/stoeffel/elm-verify-examples";
-            license = licenses.bsd3;
-            maintainers = [ maintainers.turbomack ];
-          };
+  elm-verify-examples = nodePkgs.elm-verify-examples // {
+    meta =
+      with lib;
+      nodePkgs.elm-verify-examples.meta
+      // {
+        description = "Verify examples in your docs";
+        homepage = "https://github.com/stoeffel/elm-verify-examples";
+        license = licenses.bsd3;
+        maintainers = [ maintainers.turbomack ];
       };
-    in
-    patched.override (old: {
-      inherit ESBUILD_BINARY_PATH;
-    });
+  };
 
   elm-coverage =
     let

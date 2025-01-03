From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] idris2Packages.pack: fix runtime building of Idris2 versions
Date: Fri, 03 Jan 2025 13:49:16 +0000
Message-ID: <370606.patch.fc0be3dec8dd@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/fc0be3dec8dd1598e29bad89516a01280d2e16df
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1beac4cd1023cb0d81ef32264fbc781f34f7776)
---
 pkgs/development/compilers/idris2/pack.nix | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/development/compilers/idris2/pack.nix b/pkgs/development/compilers/idris2/pack.nix
index 7e65a3f73a77..f041e3bce857 100644
--- a/pkgs/development/compilers/idris2/pack.nix
+++ b/pkgs/development/compilers/idris2/pack.nix
@@ -2,6 +2,12 @@
   lib,
   idris2Packages,
   fetchFromGitHub,
+  clang,
+  chez,
+  gmp,
+  zsh,
+  makeBinaryWrapper,
+  stdenv,
 }:
 let
   inherit (idris2Packages) idris2Api buildIdris;
@@ -42,6 +48,28 @@ let
       filepath
     ];
 
+    nativeBuildInputs = [ makeBinaryWrapper ];
+
+    buildInputs = [
+      gmp
+      clang
+      chez
+    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ zsh ];
+
+    postInstall = ''
+      wrapProgram $out/bin/pack \
+        --suffix C_INCLUDE_PATH : ${lib.makeIncludePath [ gmp ]} \
+        --suffix PATH : ${
+          lib.makeBinPath (
+            [
+              clang
+              chez
+            ]
+            ++ lib.optionals stdenv.hostPlatform.isDarwin [ zsh ]
+          )
+        }
+    '';
+
     meta = {
       description = "An Idris2 Package Manager with Curated Package Collections";
       mainProgram = "pack";

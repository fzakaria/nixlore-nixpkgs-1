From: "Yingchi Long" <i@lyc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] vscode-oss: do not patch esbuild
Date: Mon, 10 Jun 2024 02:24:39 +0000
Message-ID: <318673.patch.d768641de387@nixpkgs.nixlore.dev>
In-Reply-To: <318673@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673/commits/d768641de38701206c76fadaa7f04e42dfb5cb02
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/vscode-oss.nix             | 30 -------------------
 1 file changed, 30 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode-oss.nix b/pkgs/applications/editors/vscode/vscode-oss.nix
index b08d07237dfd..1369c1ca4ad0 100644
--- a/pkgs/applications/editors/vscode/vscode-oss.nix
+++ b/pkgs/applications/editors/vscode/vscode-oss.nix
@@ -2,9 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildGoModule,
   cacert,
-  esbuild,
   jq,
   krb5,
   libsecret,
@@ -83,32 +81,6 @@ let
     };
 
   platform = vscodePlatforms stdenv.hostPlatform;
-
-  esbuild' = esbuild.override {
-    buildGoModule =
-      args:
-      buildGoModule (
-        args
-        // rec {
-          version = "0.17.14";
-          src = fetchFromGitHub {
-            owner = "evanw";
-            repo = "esbuild";
-            rev = "v${version}";
-            hash = "sha256-4TC1d5FOZHUMuEMTcTOBLZZM+sFUswhyblI5HVWyvPA=";
-          };
-          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-        }
-      );
-  };
-
-  # replaces esbuild's download script with a binary from nixpkgs
-  patchEsbuild = path: version: ''
-    mkdir -p ${path}/node_modules/esbuild/bin
-    jq "del(.scripts.postinstall)" ${path}/node_modules/esbuild/package.json | sponge ${path}/node_modules/esbuild/package.json
-    sed -i 's/${version}/${esbuild'.version}/g' ${path}/node_modules/esbuild/lib/main.js
-    ln -s -f ${esbuild'}/bin/esbuild ${path}/node_modules/esbuild/bin/esbuild
-  '';
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -262,8 +234,6 @@ stdenv.mkDerivation (finalAttrs: {
                  --ignore-scripts                                              \
                  --ignore-engines
 
-      ${patchEsbuild "./build" "0.12.6"}
-      ${patchEsbuild "./extensions" "0.11.23"}
       # patch shebangs of node_modules to allow binary packages to build
       patchShebangs .
       # put ripgrep binary into bin so postinstall does not try to download it

From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pagefind: use available port, fmt, remove with lib
Date: Fri, 27 Sep 2024 21:28:49 +0000
Message-ID: <344950.patch.0a35428c2ee6@nixpkgs.nixlore.dev>
In-Reply-To: <344950@nixpkgs.nixlore.dev>
References: <344950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344950/commits/0a35428c2ee657265aa1ba198664296eded41176
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
Co-authored-by: pbsds <pbsds@hotmail.com>
---
 pkgs/applications/misc/pagefind/default.nix | 84 ++++++++++++---------
 1 file changed, 48 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
index fce13d526eff..9b616010dc30 100644
--- a/pkgs/applications/misc/pagefind/default.nix
+++ b/pkgs/applications/misc/pagefind/default.nix
@@ -1,17 +1,19 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, fetchNpmDeps
-, fetchurl
-, httplz
-, npmHooks
-, binaryen
-, gzip
-, nodejs
-, rustc
-, wasm-bindgen-cli
-, wasm-pack
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  fetchurl,
+  httplz,
+  binaryen,
+  gzip,
+  nodejs,
+  npmHooks,
+  python3,
+  rustc,
+  wasm-bindgen-cli,
+  wasm-pack,
 }:
 
 let
@@ -86,10 +88,22 @@ rustPlatform.buildRustPackage rec {
       cd $cargoDepsCopy/lindera-unidic
       oldHash=$(sha256sum build.rs | cut -d " " -f 1)
 
+      # serve lindera-unidic on localhost vacant port
+      httplz_port="${
+        if stdenv.buildPlatform.isDarwin then
+          ''$(python -c 'import socket; s=socket.socket(); s.bind(("", 0)); print(s.getsockname()[1]); s.close()')''
+        else
+          "34567"
+      }"
+      mkdir .lindera-http-plz
+      ln -s ${lindera-unidic-src} .lindera-http-plz/unidic-mecab-2.1.2.tar.gz
+      httplz --port "$httplz_port" -- .lindera-http-plz/ &
+      echo $! >$TMPDIR/.httplz_pid
+
       # file:// does not work
       substituteInPlace build.rs --replace-fail \
           "https://dlwqk3ibdg1xh.cloudfront.net/unidic-mecab-2.1.2.tar.gz" \
-          "http://localhost:34567/unidic-mecab-2.1.2.tar.gz"
+          "http://localhost:$httplz_port/unidic-mecab-2.1.2.tar.gz"
 
       newHash=$(sha256sum build.rs | cut -d " " -f 1)
       substituteInPlace .cargo-checksum.json --replace-fail $oldHash $newHash
@@ -98,28 +112,26 @@ rustPlatform.buildRustPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  nativeBuildInputs = [
-    binaryen
-    gzip
-    nodejs
-    rustc
-    rustc.llvmPackages.lld
-    wasm-bindgen-92
-    wasm-pack
-    httplz
-  ];
+  nativeBuildInputs =
+    [
+      binaryen
+      gzip
+      nodejs
+      rustc
+      rustc.llvmPackages.lld
+      wasm-bindgen-92
+      wasm-pack
+      httplz
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      python3
+    ];
 
   # build wasm and js assets
   # based on "test-and-build" in https://github.com/CloudCannon/pagefind/blob/main/.github/workflows/release.yml
   preBuild = ''
     export HOME=$(mktemp -d)
 
-    # serve lindera-unidic on localhost
-    mkdir .lindera-http-plz
-    ln -s ${lindera-unidic-src} .lindera-http-plz/unidic-mecab-2.1.2.tar.gz
-    httplz --port 34567 -- .lindera-http-plz/ &
-    httplz_pid=$!
-
     echo entering pagefind_web_js...
     (
       cd pagefind_web_js
@@ -147,17 +159,17 @@ rustPlatform.buildRustPackage rec {
 
   # the file is also fetched during checkPhase
   preInstall = ''
-    kill ${lib.optionalString stdenv.hostPlatform.isDarwin "-9"} $httplz_pid
+    kill ${lib.optionalString stdenv.hostPlatform.isDarwin "-9"} $(cat $TMPDIR/.httplz_pid)
   '';
 
   buildFeatures = [ "extended" ];
 
-  meta = with lib; {
+  meta = {
     description = "Generate low-bandwidth search index for your static website";
     homepage = "https://pagefind.app/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pbsds ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+    platforms = lib.platforms.unix;
     mainProgram = "pagefind";
   };
 }

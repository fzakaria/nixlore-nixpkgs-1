From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deltachat-desktop: pin deltachat-rpc-server
Date: Fri, 22 Nov 2024 19:47:07 +0000
Message-ID: <358240.patch.565a5a081651@nixpkgs.nixlore.dev>
In-Reply-To: <358240@nixpkgs.nixlore.dev>
References: <358240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358240/commits/565a5a0816512492a85d1bfeed355485bd357771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deltachat-desktop/package.nix | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index d32ef3575f67..352765077dde 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -9,6 +9,7 @@
 , pkg-config
 , pnpm_9
 , python3
+, rustPlatform
 , stdenv
 , darwin
 , testers
@@ -17,6 +18,20 @@
 }:
 
 let
+  deltachat-rpc-server' = deltachat-rpc-server.overrideAttrs rec {
+    version = "1.148.7";
+    src = fetchFromGitHub {
+      owner = "deltachat";
+      repo = "deltachat-core-rust";
+      rev = "v${version}";
+      hash = "sha256-mTNWSR4ea972tIOvg6RClEc44mKXoHDEWoLZXio8O4k=";
+    };
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      pname = "deltachat-core-rust";
+      inherit version src;
+      hash = "sha256-eDj8DIvvWWj+tfHuzR35WXlKY5klGxW+MixdN++vugk=";
+    };
+  };
   electron = electron_32;
   pnpm = pnpm_9;
 in
@@ -47,9 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
   ];
 
-  buildInputs = [
-    deltachat-rpc-server
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices
   ];
 
@@ -63,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     test \
       $(yq -r '.catalogs.default."@deltachat/jsonrpc-client".version' pnpm-lock.yaml) \
-      = ${deltachat-rpc-server.version} \
+      = ${deltachat-rpc-server'.version} \
       || (echo "error: deltachat-rpc-server version does not match jsonrpc-client" && exit 1)
 
     test \
@@ -83,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     pushd packages/target-electron/dist/*-unpacked/resources/app.asar.unpacked
     rm node_modules/@deltachat/stdio-rpc-server-*/deltachat-rpc-server
-    ln -s ${lib.getExe deltachat-rpc-server} node_modules/@deltachat/stdio-rpc-server-*
+    ln -s ${lib.getExe deltachat-rpc-server'} node_modules/@deltachat/stdio-rpc-server-*
     popd
 
     runHook postBuild

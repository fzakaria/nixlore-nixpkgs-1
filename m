From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wamr: 2.2.0 -> 2.4.1
Date: Thu, 15 May 2025 17:03:42 +0000
Message-ID: <407403.patch.ade11f7e2797@nixpkgs.nixlore.dev>
In-Reply-To: <407403@nixpkgs.nixlore.dev>
References: <407403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407403/commits/ade11f7e2797cebc64cf5c694148ecb2908abee4
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Winter <winter@winter.cafe>
Co-authored-by: Bot_wxt1221 <3264117476@qq.com>
---
 pkgs/by-name/wa/wamr/package.nix | 38 +++++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wa/wamr/package.nix b/pkgs/by-name/wa/wamr/package.nix
index 2375774f1b35..4675b919c9df 100644
--- a/pkgs/by-name/wa/wamr/package.nix
+++ b/pkgs/by-name/wa/wamr/package.nix
@@ -7,32 +7,44 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wamr";
-  version = "2.2.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wasm-micro-runtime";
-    rev = "WAMR-${finalAttrs.version}";
-    hash = "sha256-Rhn26TRyjkR30+zyosfooOGjhvG+ztYtJVQlRfzWEFo=";
+    tag = "WAMR-${finalAttrs.version}";
+    hash = "sha256-OGgd+HpzI3BMi3MuZUFyDuGVml4NeLMHu3ePgzWuIMY=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+  cmakeFlags = [
+    "-DWAMR_BUILD_SIMD=0"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinSdkVersion}"
   ];
 
-  sourceRoot =
+  postPatch =
     let
-      platform =
-        if stdenv.hostPlatform.isLinux then
-          "linux"
-        else if stdenv.hostPlatform.isDarwin then
-          "darwin"
-        else
-          throw "unsupported platform";
+      # Can't use `sourceRoot` because we need the entire
+      # source tree to be writable, as the CMake scripts
+      # write to it.
+      sourceDir =
+        let
+          platform =
+            if stdenv.hostPlatform.isLinux then
+              "linux"
+            else if stdenv.hostPlatform.isDarwin then
+              "darwin"
+            else
+              throw "unsupported platform";
+        in
+        "product-mini/platforms/${platform}";
     in
-    "${finalAttrs.src.name}/product-mini/platforms/${platform}";
+    ''
+      cd ${sourceDir}
+    '';
 
   meta = with lib; {
     description = "WebAssembly Micro Runtime";

From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: 2.2.0 -> 2.4.1
Date: Thu, 15 May 2025 17:42:18 +0000
Message-ID: <407403.c2884600970@nixpkgs.nixlore.dev>
In-Reply-To: <407403@nixpkgs.nixlore.dev>
References: <407403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407403#issuecomment-2884600970
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the issue [you mentioned in Matrix](https://matrix.to/#/#dev:nixos.org/$1H6MkvYcSFshb38TunNHmi2RYgYh8qM8eZmNdssn42Y):
```diff
diff --git a/pkgs/by-name/wa/wamr/package.nix b/pkgs/by-name/wa/wamr/package.nix
index 2375774f1b..afbf4cfff6 100644
--- a/pkgs/by-name/wa/wamr/package.nix
+++ b/pkgs/by-name/wa/wamr/package.nix
@@ -16,24 +16,33 @@
     hash = "sha256-Rhn26TRyjkR30+zyosfooOGjhvG+ztYtJVQlRfzWEFo=";
   };
 
+  postPatch =
+    let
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
+    in
+    ''
+      cd ${sourceDir}
+    '';
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinSdkVersion}"
   ];
 
-  sourceRoot =
-    let
-      platform =
-        if stdenv.hostPlatform.isLinux then
-          "linux"
-        else if stdenv.hostPlatform.isDarwin then
-          "darwin"
-        else
-          throw "unsupported platform";
-    in
-    "${finalAttrs.src.name}/product-mini/platforms/${platform}";
-
   meta = with lib; {
     description = "WebAssembly Micro Runtime";
     homepage = "https://github.com/bytecodealliance/wasm-micro-runtime";
```

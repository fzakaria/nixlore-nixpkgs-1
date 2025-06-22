From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] jetbrains: patch libxml2 dependency
Date: Sun, 22 Jun 2025 15:48:13 +0000
Message-ID: <419026.patch.2f1f373630a5@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026/commits/2f1f373630a56e7e708cd69d4ec4ac4277cb75b1
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 104 +++++++-----------
 1 file changed, 38 insertions(+), 66 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index d6e149521159..ae843364d84f 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -91,7 +91,7 @@ let
         ++ lib.optionals (stdenv.hostPlatform.isLinux && forceWayland) [
           ''--add-flags "\''${WAYLAND_DISPLAY:+-Dawt.toolkit.name=WLToolkit}"''
         ];
-      extraLdPath = extraLdPath ++ lib.optionals (stdenv.hostPlatform.isLinux) [ libGL ];
+      extraLdPath = extraLdPath ++ lib.optionals stdenv.hostPlatform.isLinux [ libGL ];
       src =
         if fromSource then
           communitySources."${pname}"
@@ -160,6 +160,18 @@ let
       }
     );
 
+  patchSharedLibs = lib.optionalString stdenv.hostPlatform.isLinux ''
+    ls -d \
+      $out/*/bin/*/linux/*/lib/liblldb.so \
+      $out/*/bin/*/linux/*/lib/python3.8/lib-dynload/* \
+      $out/*/plugins/*/bin/*/linux/*/lib/liblldb.so \
+      $out/*/plugins/*/bin/*/linux/*/lib/python3.8/lib-dynload/* |
+    xargs patchelf \
+      --replace-needed libssl.so.10 libssl.so \
+      --replace-needed libcrypto.so.10 libcrypto.so \
+      --replace-needed libcrypt.so.1 libcrypt.so \
+      ${lib.optionalString stdenv.hostPlatform.isAarch "--replace-needed libxml2.so.2 libxml2.so"}
+  '';
 in
 rec {
   # Sorted alphabetically
@@ -176,7 +188,7 @@ rec {
     (mkJetBrainsProduct {
       pname = "clion";
       extraBuildInputs =
-        lib.optionals (stdenv.hostPlatform.isLinux) [
+        lib.optionals stdenv.hostPlatform.isLinux [
           fontconfig
           python3
           stdenv.cc.cc
@@ -185,7 +197,7 @@ rec {
           lttng-ust_2_12
           musl
         ]
-        ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+        ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
           expat
           libxml2
           xz
@@ -194,35 +206,17 @@ rec {
       (attrs: {
         postInstall =
           (attrs.postInstall or "")
-          + lib.optionalString (stdenv.hostPlatform.isLinux) ''
-            (
-              cd $out/clion
-
-              for dir in plugins/clion-radler/DotFiles/linux-*; do
-                rm -rf $dir/dotnet
-                ln -s ${dotnet-sdk}/share/dotnet $dir/dotnet
-              done
-            )
+          + lib.optionalString stdenv.hostPlatform.isLinux ''
+            for dir in $out/clion/plugins/clion-radler/DotFiles/linux-*; do
+              rm -rf $dir/dotnet
+              ln -s ${dotnet-sdk}/share/dotnet $dir/dotnet
+            done
           '';
 
-        postFixup =
-          (attrs.postFixup or "")
-          + lib.optionalString (stdenv.hostPlatform.isLinux) ''
-            (
-              cd $out/clion
-
-              # I think the included gdb has a couple of patches, so we patch it instead of replacing
-              ls -d $PWD/bin/gdb/linux/*/lib/python3.8/lib-dynload/* |
-              xargs patchelf \
-                --replace-needed libssl.so.10 libssl.so \
-                --replace-needed libcrypto.so.10 libcrypto.so
-
-              ls -d $PWD/bin/lldb/linux/*/lib/python3.8/lib-dynload/* |
-              xargs patchelf \
-                --replace-needed libssl.so.10 libssl.so \
-                --replace-needed libcrypto.so.10 libcrypto.so
-            )
-          '';
+        postFixup = ''
+          ${attrs.postFixup or ""}
+          ${patchSharedLibs}
+        '';
       });
 
   datagrip = mkJetBrainsProduct {
@@ -335,7 +329,7 @@ rec {
         lttng-ust_2_12
         musl
       ]
-      ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
         expat
         libxml2
         xz
@@ -350,21 +344,13 @@ rec {
       (attrs: {
         postInstall =
           (attrs.postInstall or "")
-          + lib.optionalString (stdenv.hostPlatform.isLinux) ''
-            (
-              cd $out/rider
-
-              ls -d $PWD/plugins/cidr-debugger-plugin/bin/lldb/linux/*/lib/python3.8/lib-dynload/* |
-              xargs patchelf \
-                --replace-needed libssl.so.10 libssl.so \
-                --replace-needed libcrypto.so.10 libcrypto.so \
-                --replace-needed libcrypt.so.1 libcrypt.so
-
-              for dir in lib/ReSharperHost/linux-*; do
-                rm -rf $dir/dotnet
-                ln -s ${dotnet-sdk}/share/dotnet $dir/dotnet
-              done
-            )
+          + lib.optionalString stdenv.hostPlatform.isLinux ''
+            ${patchSharedLibs}
+
+            for dir in $out/rider/lib/ReSharperHost/linux-*; do
+              rm -rf $dir/dotnet
+              ln -s ${dotnet-sdk}/share/dotnet $dir/dotnet
+            done
           '';
       });
 
@@ -380,38 +366,24 @@ rec {
     (mkJetBrainsProduct {
       pname = "rust-rover";
       extraBuildInputs =
-        lib.optionals (stdenv.hostPlatform.isLinux) [
+        lib.optionals stdenv.hostPlatform.isLinux [
           python3
           openssl
           libxcrypt-legacy
           fontconfig
           xorg.libX11
         ]
-        ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+        ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch) [
           expat
           libxml2
           xz
         ];
     }).overrideAttrs
       (attrs: {
-        postFixup =
-          (attrs.postFixup or "")
-          + lib.optionalString (stdenv.hostPlatform.isLinux) ''
-            (
-              cd $out/rust-rover
-
-              # Copied over from clion (gdb seems to have a couple of patches)
-              ls -d $PWD/bin/gdb/linux/*/lib/python3.8/lib-dynload/* |
-              xargs patchelf \
-                --replace-needed libssl.so.10 libssl.so \
-                --replace-needed libcrypto.so.10 libcrypto.so
-
-              ls -d $PWD/bin/lldb/linux/*/lib/python3.8/lib-dynload/* |
-              xargs patchelf \
-                --replace-needed libssl.so.10 libssl.so \
-                --replace-needed libcrypto.so.10 libcrypto.so
-            )
-          '';
+        postFixup = ''
+          ${attrs.postFixup or ""}
+          ${patchSharedLibs}
+        '';
       });
 
   webstorm = mkJetBrainsProduct {

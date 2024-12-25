From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] Update package.nix
Date: Wed, 25 Dec 2024 17:02:49 +0000
Message-ID: <368162.patch.77f3812924e8@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/77f3812924e8df1b8022fd646964f0085121094c
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manager-io/package.nix | 56 +++++++++++++-------------
 1 file changed, 27 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
index 152fc4f3ba30..9b4ead94fa62 100644
--- a/pkgs/by-name/ma/manager-io/package.nix
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -3,7 +3,6 @@
   fetchurl,
   lib,
   appimageTools,
-
   icu,
   webkitgtk_6_0,
   webkitgtk_4_0, # for older devices
@@ -38,22 +37,22 @@ let
 
       in
       ''
-        				patchelf \
-        					--add-needed libicui18n.so \
-        					--add-needed libicuuc.so \
-        					$out/opt/manager/libcoreclr.so \
-        					$out/opt/manager/*System.Globalization.Native.so
-        				patchelf \
-        					--add-needed libgssapi_krb5.so \
-        					$out/opt/manager/*System.Net.Security.Native.so
-        				patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/opt/manager/libcoreclrtraceptprovider.so
-        				patchelf --add-needed libssl.so \
-        					 $out/opt/manager/*System.Security.Cryptography.Native.OpenSsl.so
-        				patchelf \
-        					--set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        					--set-rpath "${libPath}" \
-        					$out/opt/manager/ManagerDesktop
-        			'';
+        patchelf \
+         --add-needed libicui18n.so \
+         --add-needed libicuuc.so \
+         $out/opt/manager/libcoreclr.so \
+         $out/opt/manager/*System.Globalization.Native.so
+        patchelf \
+         --add-needed libgssapi_krb5.so \
+         $out/opt/manager/*System.Net.Security.Native.so
+        patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/opt/manager/libcoreclrtraceptprovider.so
+        patchelf --add-needed libssl.so \
+         $out/opt/manager/*System.Security.Cryptography.Native.OpenSsl.so
+        patchelf \
+         --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+         --set-rpath "${libPath}" \
+         $out/opt/manager/ManagerDesktop
+      '';
   };
 in
 
@@ -61,20 +60,19 @@ appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
-        install -m 444 -D ${appimageContents}/manager.desktop -t $out/share/applications
-    		cp -r ${appimageContents}/usr/share/icons $out/share
+    install -m 444 -D ${appimageContents}/manager.desktop -t $out/share/applications
+    cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
-  extraPkgs =
-    pkgs: with pkgs; [
-      icu
-      webkitgtk_6_0
-      webkitgtk_4_0 # for older devices
-      mono
-      libnotify
-      stdenv.cc.cc
-      lttng-ust
-    ];
+  extraPkgs = [
+    icu
+    webkitgtk_6_0
+    webkitgtk_4_0 # for older devices
+    mono
+    libnotify
+    stdenv.cc.cc
+    lttng-ust
+  ];
 
   meta = {
     description = "Free Accounting software for Windows, Mac and Linux";

From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] Update package.nix
Date: Wed, 25 Dec 2024 17:02:48 +0000
Message-ID: <368162.patch.302dad14dec5@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/302dad14dec591acc8db00c70bf8c11adbfe3679
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manager-io/package.nix | 126 +++++++++++++------------
 1 file changed, 64 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
index 00c198d4a75c..152fc4f3ba30 100644
--- a/pkgs/by-name/ma/manager-io/package.nix
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -1,78 +1,80 @@
 {
-	stdenv,
-	fetchurl,
-	lib,
-	appimageTools,
+  stdenv,
+  fetchurl,
+  lib,
+  appimageTools,
 
-	icu,
-	webkitgtk_6_0,
-	webkitgtk_4_0, # for older devices
-	mono,
-	libnotify,
-	lttng-ust,
-}: 
+  icu,
+  webkitgtk_6_0,
+  webkitgtk_4_0, # for older devices
+  mono,
+  libnotify,
+  lttng-ust,
+}:
 
-let 
-	pname = "manager-io";
-	version = "24.12.23.1999";
+let
+  pname = "manager-io";
+  version = "24.12.23.1999";
   name = "${pname}-${version}";
-	src = fetchurl {
-	  url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
-		hash = "sha256-RwpuI08w0lnP+2V4tiubw4wzc6ya6sAajJi4k5eUyzo=";
-	}; 
+  src = fetchurl {
+    url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
+    hash = "sha256-RwpuI08w0lnP+2V4tiubw4wzc6ya6sAajJi4k5eUyzo=";
+  };
 
-	appimageContents = appimageTools.extract {
-		inherit pname version src;
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
 
-		postExtra = 
-			let 
-				libPath = lib.makeLibraryPath [
-					icu
-					webkitgtk_6_0
-					webkitgtk_4_0 # for older devices
-					mono 
-					libnotify
-					stdenv.cc.cc
-					lttng-ust
-				];
+    postExtra =
+      let
+        libPath = lib.makeLibraryPath [
+          icu
+          webkitgtk_6_0
+          webkitgtk_4_0 # for older devices
+          mono
+          libnotify
+          stdenv.cc.cc
+          lttng-ust
+        ];
 
-			in ''
-				patchelf \
-					--add-needed libicui18n.so \
-					--add-needed libicuuc.so \
-					$out/opt/manager/libcoreclr.so \
-					$out/opt/manager/*System.Globalization.Native.so
-				patchelf \
-					--add-needed libgssapi_krb5.so \
-					$out/opt/manager/*System.Net.Security.Native.so
-				patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/opt/manager/libcoreclrtraceptprovider.so
-				patchelf --add-needed libssl.so \
-					 $out/opt/manager/*System.Security.Cryptography.Native.OpenSsl.so
-				patchelf \
-					--set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-					--set-rpath "${libPath}" \
-					$out/opt/manager/ManagerDesktop
-			'';
-    };
+      in
+      ''
+        				patchelf \
+        					--add-needed libicui18n.so \
+        					--add-needed libicuuc.so \
+        					$out/opt/manager/libcoreclr.so \
+        					$out/opt/manager/*System.Globalization.Native.so
+        				patchelf \
+        					--add-needed libgssapi_krb5.so \
+        					$out/opt/manager/*System.Net.Security.Native.so
+        				patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/opt/manager/libcoreclrtraceptprovider.so
+        				patchelf --add-needed libssl.so \
+        					 $out/opt/manager/*System.Security.Cryptography.Native.OpenSsl.so
+        				patchelf \
+        					--set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        					--set-rpath "${libPath}" \
+        					$out/opt/manager/ManagerDesktop
+        			'';
+  };
 in
 
 appimageTools.wrapType2 {
-	inherit pname version src;
+  inherit pname version src;
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/manager.desktop -t $out/share/applications
-		cp -r ${appimageContents}/usr/share/icons $out/share
+        install -m 444 -D ${appimageContents}/manager.desktop -t $out/share/applications
+    		cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
-	extraPkgs = pkgs: with pkgs; [
-		icu 
-		webkitgtk_6_0
-		webkitgtk_4_0 # for older devices
-		mono 
-		libnotify
-		stdenv.cc.cc
-		lttng-ust
-	];
+  extraPkgs =
+    pkgs: with pkgs; [
+      icu
+      webkitgtk_6_0
+      webkitgtk_4_0 # for older devices
+      mono
+      libnotify
+      stdenv.cc.cc
+      lttng-ust
+    ];
 
   meta = {
     description = "Free Accounting software for Windows, Mac and Linux";
@@ -84,4 +86,4 @@ appimageTools.wrapType2 {
       "x86_64-linux"
     ];
   };
-}
\ No newline at end of file
+}

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libreoffice-qt` requires SAL_USE_VCLPLUGIN to be set to kf5 for KDE Plasma 6
Date: Fri, 17 May 2024 09:48:22 +0000
Message-ID: <295015.c2117169521@nixpkgs.nixlore.dev>
In-Reply-To: <295015@nixpkgs.nixlore.dev>
References: <295015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295015#issuecomment-2117169521
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to investigate why libreoffice won't detect the correct `VCLPLUGIN` to use? Relevant link:

https://wiki.documentfoundation.org/Development/Environment_variables

Perhaps we should also modify the `libreoffice/wrapper.nix` to include that variable, if `kdeIntegration` is set. Possible patch to apply:

```diff
diff --git i/pkgs/applications/office/libreoffice/wrapper.nix w/pkgs/applications/office/libreoffice/wrapper.nix
index 013a2ee5575e..fa433c7714da 100644
--- i/pkgs/applications/office/libreoffice/wrapper.nix
+++ w/pkgs/applications/office/libreoffice/wrapper.nix
@@ -18,6 +18,7 @@
 # Configuration options for the wrapper
 , extraMakeWrapperArgs ? []
 , dbusVerify ? stdenv.isLinux
+, vcplugin ? null
 , dbus
 }:
 
@@ -25,6 +26,17 @@ let
   inherit (unwrapped) version;
   major = lib.versions.major version;
   minor = lib.versions.minor version;
+  vcplugin' = if builtins.isNull vcplugin then
+    if unwrapped.kdeIntegration then
+      "KF5"
+    else
+      null
+  else
+    if builtins.isString vcplugin then
+      vcplugin
+    else
+      throw "vcplugin argument of libreoffice wrapper is not a string"
+  ;
 
   makeWrapperArgs = builtins.concatStringsSep " " ([
     "--set" "GDK_PIXBUF_MODULE_FILE" "${librsvg}/${gdk-pixbuf.moduleDir}.cache"
@@ -36,6 +48,8 @@ let
     "--prefix" "GST_PLUGIN_SYSTEM_PATH_1_0" ":"
       "${lib.makeSearchPath "lib/girepository-1.0" unwrapped.gst_packages}"
     "--suffix" "PATH" ":" "${lib.makeBinPath [ coreutils gnugrep ]}"
+  ] ++ lib.optionals (builtins.isString vcplugin') [
+    "--set" "SAL_USE_VCLPLUGIN" vcplugin'
   ] ++ lib.optionals unwrapped.kdeIntegration [
     "--prefix" "QT_PLUGIN_PATH" ":" "${
       lib.makeSearchPath
```

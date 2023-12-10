From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_usb: change src
Date: Sun, 10 Dec 2023 03:41:05 +0000
Message-ID: <273266.patch.01b5f75fa640@nixpkgs.nixlore.dev>
In-Reply-To: <273266@nixpkgs.nixlore.dev>
References: <273266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273266/commits/01b5f75fa6402877271409edd7319bb72b09a003
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam_usb/default.nix | 50 ++++++++++++----------
 1 file changed, 28 insertions(+), 22 deletions(-)

diff --git a/pkgs/os-specific/linux/pam_usb/default.nix b/pkgs/os-specific/linux/pam_usb/default.nix
index 1264894ad0c9..0f3a8186154b 100644
--- a/pkgs/os-specific/linux/pam_usb/default.nix
+++ b/pkgs/os-specific/linux/pam_usb/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, dbus, libxml2, pam, pkg-config, pmount, python2Packages, writeScript, runtimeShell }:
+{ lib, stdenv, fetchFromGitHub, makeWrapper, dbus, libxml2, pam, pkg-config, pmount, python2Packages, writeScript, runtimeShell }:
 
 let
 
@@ -9,23 +9,24 @@ let
     let
       name = baseNameOf path;
       bin = "${drv}${path}";
-    in assert name != "";
-      writeScript "setUID-${name}" ''
-        #!${runtimeShell}
-        inode=$(stat -Lc %i ${bin})
-        for file in $(type -ap ${name}); do
-          case $(stat -Lc %a $file) in
-            ([2-7][0-7][0-7][0-7])
-              if test -r "$file".real; then
-                orig=$(cat "$file".real)
-                if test $inode = $(stat -Lc %i "$orig"); then
-                  exec "$file" "$@"
-                fi
-              fi;;
-          esac
-        done
-        exec ${bin} "$@"
-      '';
+    in
+    assert name != "";
+    writeScript "setUID-${name}" ''
+      #!${runtimeShell}
+      inode=$(stat -Lc %i ${bin})
+      for file in $(type -ap ${name}); do
+        case $(stat -Lc %a $file) in
+          ([2-7][0-7][0-7][0-7])
+            if test -r "$file".real; then
+              orig=$(cat "$file".real)
+              if test $inode = $(stat -Lc %i "$orig"); then
+                exec "$file" "$@"
+              fi
+            fi;;
+        esac
+      done
+      exec ${bin} "$@"
+    '';
 
   pmountBin = useSetUID pmount "/bin/pmount";
   pumountBin = useSetUID pmount "/bin/pumount";
@@ -36,9 +37,11 @@ stdenv.mkDerivation rec {
   pname = "pam_usb";
   version = "0.5.0";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/pamusb/pam_usb-${version}.tar.gz";
-    sha256 = "1g1w0s9d8mfld8abrn405ll5grv3xgs0b0hsganrz6qafdq9j7q1";
+  src = fetchFromGitHub {
+    owner = "aluzzardi";
+    repo = "pam_usb";
+    rev = version;
+    hash = "sha256-f8uExxXJixvczLXlWpn0XuE4Bx1uh8oL04dkomNC5Gc=";
   };
 
   nativeBuildInputs = [
@@ -48,7 +51,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     # pam_usb dependencies
-    dbus libxml2 pam pmount
+    dbus
+    libxml2
+    pam
+    pmount
     # pam_usb's tools dependencies
     python
     # cElementTree is included with python 2.5 and later.

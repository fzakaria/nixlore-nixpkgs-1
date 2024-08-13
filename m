From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/55] wpa_supplicant: remove 'with lib;'
Date: Tue, 13 Aug 2024 20:27:02 +0000
Message-ID: <334470.patch.3f341012837f@nixpkgs.nixlore.dev>
In-Reply-To: <334470@nixpkgs.nixlore.dev>
References: <334470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334470/commits/3f341012837fe1d7ae7aea7224aea51b5991b6af
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/wpa_supplicant/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index 617eadbcc59f..4770f0956d56 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -5,7 +5,6 @@
 , withPcsclite ? !stdenv.hostPlatform.isStatic, pcsclite
 }:
 
-with lib;
 stdenv.mkDerivation rec {
   version = "2.11";
 
@@ -70,12 +69,12 @@ stdenv.mkDerivation rec {
     CONFIG_WPS_NFS=y
     CONFIG_SUITEB=y
     CONFIG_SUITEB192=y
-  '' + optionalString withPcsclite ''
+  '' + lib.optionalString withPcsclite ''
     CONFIG_EAP_SIM=y
     CONFIG_EAP_AKA=y
     CONFIG_EAP_AKA_PRIME=y
     CONFIG_PCSC=y
-  '' + optionalString dbusSupport ''
+  '' + lib.optionalString dbusSupport ''
     CONFIG_CTRL_IFACE_DBUS=y
     CONFIG_CTRL_IFACE_DBUS_NEW=y
     CONFIG_CTRL_IFACE_DBUS_INTRO=y
@@ -84,7 +83,7 @@ stdenv.mkDerivation rec {
     # not =n, as one may expect, but undefine.
     #
     # This config is sourced into makefile.
-    + optionalString (!dbusSupport) ''
+    + lib.optionalString (!dbusSupport) ''
     undefine CONFIG_CTRL_IFACE_DBUS
     undefine CONFIG_CTRL_IFACE_DBUS_NEW
     undefine CONFIG_CTRL_IFACE_DBUS_INTRO
@@ -105,13 +104,13 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace /usr/local $out
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE \
       -I$(echo "${lib.getDev libnl}"/include/libnl*/) \
-      ${optionalString withPcsclite "-I${lib.getDev pcsclite}/include/PCSC/"}"
+      ${lib.optionalString withPcsclite "-I${lib.getDev pcsclite}/include/PCSC/"}"
   '';
 
   buildInputs = [ openssl libnl ]
-    ++ optional dbusSupport dbus
-    ++ optional withReadline readline
-    ++ optional withPcsclite pcsclite;
+    ++ lib.optional dbusSupport dbus
+    ++ lib.optional withReadline readline
+    ++ lib.optional withPcsclite pcsclite;
 
   nativeBuildInputs = [ pkg-config ];
 

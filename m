From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libticables2: 1.3.5 -> 1.3.6
Date: Thu, 02 Jan 2025 23:20:21 +0000
Message-ID: <370419.patch.d5209d290605@nixpkgs.nixlore.dev>
In-Reply-To: <370419@nixpkgs.nixlore.dev>
References: <370419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370419/commits/d5209d290605ff0e8fe6b4eed1b5de07117bac5e
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libticables2/69-libsane.rules | 18 ++++++++
 pkgs/by-name/li/libticables2/package.nix      | 41 ++++++-------------
 2 files changed, 31 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/li/libticables2/69-libsane.rules

diff --git a/pkgs/by-name/li/libticables2/69-libsane.rules b/pkgs/by-name/li/libticables2/69-libsane.rules
new file mode 100644
index 000000000000..edf812c30ea8
--- /dev/null
+++ b/pkgs/by-name/li/libticables2/69-libsane.rules
@@ -0,0 +1,18 @@
+ACTION!="add", GOTO="libticables_end"
+
+# serial device (assume TI calculator)
+KERNEL=="ttyS[0-3]", ENV{ID_PDA}="1"
+# parallel device (assume TI calculator)
+SUBSYSTEM=="ppdev", ENV{ID_PDA}="1"
+# SilverLink
+SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e001", ENV{ID_PDA}="1"
+# TI-84+ DirectLink
+SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e003", ENV{ID_PDA}="1"
+# TI-89 Titanium DirectLink
+SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e004", ENV{ID_PDA}="1"
+# TI-84+ SE DirectLink
+SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e008", ENV{ID_PDA}="1"
+# TI-Nspire DirectLink
+SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e012", ENV{ID_PDA}="1"
+
+LABEL="libticables_end"
diff --git a/pkgs/by-name/li/libticables2/package.nix b/pkgs/by-name/li/libticables2/package.nix
index 162b8332c7f5..85be4806b2d1 100644
--- a/pkgs/by-name/li/libticables2/package.nix
+++ b/pkgs/by-name/li/libticables2/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitHub,
   fetchpatch,
   pkg-config,
   autoreconfHook,
@@ -9,20 +9,24 @@
   libusb1,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libticables2";
-  version = "1.3.5";
-  src = fetchurl {
-    url = "mirror://sourceforge/tilp/${pname}-${version}.tar.bz2";
-    sha256 = "08j5di0cgix9vcpdv7b8xhxdjkk9zz7fqfnv3l4apk3jdr8vcvqc";
+  version = "1.3.6";
+  src = fetchFromGitHub {
+    owner = "debrouxl";
+    repo = "tilibs";
+    rev = "aae5bcf4a6b7c653eaf1d80c752e74eff042b4b5";
+    hash = "sha256-W2SkOsqm3HJ3z6RHua5LQW6Mq1VQHGcouz0Cu/zENJE=";
   };
 
+  sourceRoot = finalAttrs.src.name + "/libticables/trunk";
+
   patches = [
     (fetchpatch {
       name = "add-support-for-aarch64-macos-target-triple.patch";
       url = "https://github.com/debrouxl/tilibs/commit/ef41c51363b11521460f33e8c332db7b0a9ca085.patch";
-      stripLen = 2;
       sha256 = "sha256-oTR1ACEZI0fjErpnFXTCnfLT1mo10Ypy0q0D8NOPNsM=";
+      relative = "ticables/trunk";
     })
   ];
 
@@ -42,26 +46,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     mkdir -p $out/etc/udev/rules.d
-    cat > $out/etc/udev/rules.d/69-libsane.rules << EOF
-      ACTION!="add", GOTO="libticables_end"
-
-      # serial device (assume TI calculator)
-      KERNEL=="ttyS[0-3]", ENV{ID_PDA}="1"
-      # parallel device (assume TI calculator)
-      SUBSYSTEM=="ppdev", ENV{ID_PDA}="1"
-      # SilverLink
-      SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e001", ENV{ID_PDA}="1"
-      # TI-84+ DirectLink
-      SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e003", ENV{ID_PDA}="1"
-      # TI-89 Titanium DirectLink
-      SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e004", ENV{ID_PDA}="1"
-      # TI-84+ SE DirectLink
-      SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e008", ENV{ID_PDA}="1"
-      # TI-Nspire DirectLink
-      SUBSYSTEM=="usb", ATTR{idVendor}=="0451", ATTR{idProduct}=="e012", ENV{ID_PDA}="1"
-
-      LABEL="libticables_end"
-    EOF
+    cp ${./69-libsane.rules} $out/etc/udev/rules.d/69-libsane.rules
   '';
 
   meta = with lib; {
@@ -75,4 +60,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = with platforms; linux ++ darwin;
   };
-}
+})

From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softether: format and move to new pkgs/by-name structure
Date: Mon, 23 Sep 2024 14:43:10 +0000
Message-ID: <343977.patch.c93497e05007@nixpkgs.nixlore.dev>
In-Reply-To: <343977@nixpkgs.nixlore.dev>
References: <343977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343977/commits/c93497e050078cee69208856f5a8178484507fef
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softether/package.nix | 50 +++++++++++++++++++++++++++
 pkgs/servers/softether/default.nix    | 38 --------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 50 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/so/softether/package.nix
 delete mode 100644 pkgs/servers/softether/default.nix

diff --git a/pkgs/by-name/so/softether/package.nix b/pkgs/by-name/so/softether/package.nix
new file mode 100644
index 000000000000..2f7cba342808
--- /dev/null
+++ b/pkgs/by-name/so/softether/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openssl,
+  readline,
+  ncurses,
+  zlib,
+  dataDir ? "/var/lib/softether",
+}:
+
+stdenv.mkDerivation rec {
+  pname = "softether";
+  version = "4.38";
+  build = "9760";
+
+  src = fetchurl {
+    url = "https://github.com/SoftEtherVPN/SoftEtherVPN_Stable/releases/download/v${version}-${build}-rtm/softether-src-v${version}-${build}-rtm.tar.gz";
+    sha256 = "0d8zahi9lkv72jh8yj66pwrsi4451vk113d3khzrzgbic6s2i0g6";
+  };
+
+  buildInputs = [
+    openssl
+    readline
+    ncurses
+    zlib
+  ];
+
+  preConfigure = ''
+    ./configure
+  '';
+
+  buildPhase = ''
+    mkdir -p $out/bin
+    sed -i \
+      -e "/INSTALL_BINDIR=/s|/usr/bin|/bin|g" \
+      -e "/_DIR=/s|/usr|${dataDir}|g" \
+      -e "s|\$(INSTALL|$out/\$(INSTALL|g" \
+      -e "/echo/s|echo $out/|echo |g" \
+      Makefile
+  '';
+
+  meta = with lib; {
+    description = "Open-Source Free Cross-platform Multi-protocol VPN Program";
+    homepage = "https://www.softether.org/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.rick68 ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/servers/softether/default.nix b/pkgs/servers/softether/default.nix
deleted file mode 100644
index 976521f061d9..000000000000
--- a/pkgs/servers/softether/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchurl
-, openssl, readline, ncurses, zlib
-, dataDir ? "/var/lib/softether" }:
-
-stdenv.mkDerivation rec {
-  pname = "softether";
-  version = "4.38";
-  build = "9760";
-
-  src = fetchurl {
-    url = "https://github.com/SoftEtherVPN/SoftEtherVPN_Stable/releases/download/v${version}-${build}-rtm/softether-src-v${version}-${build}-rtm.tar.gz";
-    sha256 = "0d8zahi9lkv72jh8yj66pwrsi4451vk113d3khzrzgbic6s2i0g6";
-  };
-
-  buildInputs = [ openssl readline ncurses zlib ];
-
-  preConfigure = ''
-    ./configure
-  '';
-
-  buildPhase = ''
-    mkdir -p $out/bin
-    sed -i \
-      -e "/INSTALL_BINDIR=/s|/usr/bin|/bin|g" \
-      -e "/_DIR=/s|/usr|${dataDir}|g" \
-      -e "s|\$(INSTALL|$out/\$(INSTALL|g" \
-      -e "/echo/s|echo $out/|echo |g" \
-      Makefile
-  '';
-
-  meta = with lib; {
-    description = "Open-Source Free Cross-platform Multi-protocol VPN Program";
-    homepage = "https://www.softether.org/";
-    license = licenses.asl20;
-    maintainers = [ maintainers.rick68 ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20802383bd4c..6221858b735d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25133,8 +25133,6 @@ with pkgs;
 
   oidentd = callPackage ../servers/identd/oidentd { };
 
-  softether = callPackage ../servers/softether { };
-
   qboot = pkgsi686Linux.callPackage ../applications/virtualization/qboot { };
 
   rust-hypervisor-firmware = callPackage ../applications/virtualization/rust-hypervisor-firmware { };

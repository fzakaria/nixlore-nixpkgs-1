From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rpiboot: migrate to by-name
Date: Thu, 24 Oct 2024 18:16:11 +0000
Message-ID: <350985.patch.9808443bdd62@nixpkgs.nixlore.dev>
In-Reply-To: <350985@nixpkgs.nixlore.dev>
References: <350985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350985/commits/9808443bdd62a97cd7526972cb517e10b3696acd
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpiboot/package.nix       | 37 +++++++++++++++++++++++
 pkgs/development/misc/rpiboot/default.nix | 37 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/rp/rpiboot/package.nix
 delete mode 100644 pkgs/development/misc/rpiboot/default.nix

diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
new file mode 100644
index 000000000000..53b8c0326b1b
--- /dev/null
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchFromGitHub, libusb1, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "rpiboot";
+  version = "20221215-105525";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "usbboot";
+    rev = version;
+    hash = "sha256-Y77IrDblXmnpZleJ3zTyiGDYLZ7gNxASXpqUzwS1NCU=";
+  };
+
+  buildInputs = [ libusb1 ];
+  nativeBuildInputs = [ pkg-config ];
+
+  patchPhase = ''
+    sed -i "s@/usr/@$out/@g" main.c
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/rpiboot
+    cp rpiboot $out/bin
+    cp -r msd $out/share/rpiboot
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/raspberrypi/usbboot";
+    changelog = "https://github.com/raspberrypi/usbboot/blob/${version}/debian/changelog";
+    description = "Utility to boot a Raspberry Pi CM/CM3/CM4/Zero over USB";
+    mainProgram = "rpiboot";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cartr flokli ];
+    platforms = [ "aarch64-linux" "aarch64-darwin" "armv7l-linux" "armv6l-linux" "x86_64-linux" "x86_64-darwin" ];
+  };
+}
diff --git a/pkgs/development/misc/rpiboot/default.nix b/pkgs/development/misc/rpiboot/default.nix
deleted file mode 100644
index 53b8c0326b1b..000000000000
--- a/pkgs/development/misc/rpiboot/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, libusb1, pkg-config }:
-
-stdenv.mkDerivation rec {
-  pname = "rpiboot";
-  version = "20221215-105525";
-
-  src = fetchFromGitHub {
-    owner = "raspberrypi";
-    repo = "usbboot";
-    rev = version;
-    hash = "sha256-Y77IrDblXmnpZleJ3zTyiGDYLZ7gNxASXpqUzwS1NCU=";
-  };
-
-  buildInputs = [ libusb1 ];
-  nativeBuildInputs = [ pkg-config ];
-
-  patchPhase = ''
-    sed -i "s@/usr/@$out/@g" main.c
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/rpiboot
-    cp rpiboot $out/bin
-    cp -r msd $out/share/rpiboot
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/raspberrypi/usbboot";
-    changelog = "https://github.com/raspberrypi/usbboot/blob/${version}/debian/changelog";
-    description = "Utility to boot a Raspberry Pi CM/CM3/CM4/Zero over USB";
-    mainProgram = "rpiboot";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ cartr flokli ];
-    platforms = [ "aarch64-linux" "aarch64-darwin" "armv7l-linux" "armv6l-linux" "x86_64-linux" "x86_64-darwin" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e98ee48b794f..c8c1a35fbc86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11875,8 +11875,6 @@ with pkgs;
 
   rpPPPoE = callPackage ../tools/networking/rp-pppoe { };
 
-  rpiboot = callPackage ../development/misc/rpiboot { };
-
   rpm = callPackage ../tools/package-management/rpm {
     python = python3;
     lua = lua5_4;

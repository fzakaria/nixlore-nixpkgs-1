From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dynamips: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Sun, 22 Sep 2024 18:29:10 +0000
Message-ID: <343777.patch.020dfe613db6@nixpkgs.nixlore.dev>
In-Reply-To: <343777@nixpkgs.nixlore.dev>
References: <343777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343777/commits/020dfe613db65bb68812c60f02cb6eb81ea27771
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dynamips/default.nix            | 42 ----------------
 pkgs/by-name/dy/dynamips/package.nix          | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/emulators/dynamips/default.nix
 create mode 100644 pkgs/by-name/dy/dynamips/package.nix

diff --git a/pkgs/applications/emulators/dynamips/default.nix b/pkgs/applications/emulators/dynamips/default.nix
deleted file mode 100644
index 1abc0dcf5236..000000000000
--- a/pkgs/applications/emulators/dynamips/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, libelf
-, libpcap
-, nix-update-script
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dynamips";
-  version = "0.2.23";
-
-  src = fetchFromGitHub {
-    owner = "GNS3";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-+h+WsZ/QrDd+dNrR6CJb2uMG+vbUvK8GTxFJZOxknL0=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ libelf libpcap ];
-
-  cmakeFlags = [ "-DDYNAMIPS_CODE=stable" ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    inherit (src.meta) homepage;
-    description = "Cisco router emulator";
-    longDescription = ''
-      Dynamips is an emulator computer program that was written to emulate Cisco
-      routers.
-    '';
-    license = licenses.gpl2Plus;
-    mainProgram = "dynamips";
-    maintainers = with maintainers; [ primeos ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/by-name/dy/dynamips/package.nix b/pkgs/by-name/dy/dynamips/package.nix
new file mode 100644
index 000000000000..c34bd37c0bdd
--- /dev/null
+++ b/pkgs/by-name/dy/dynamips/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  libelf,
+  libpcap,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dynamips";
+  version = "0.2.23";
+
+  src = fetchFromGitHub {
+    owner = "GNS3";
+    repo = "dynamips";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-+h+WsZ/QrDd+dNrR6CJb2uMG+vbUvK8GTxFJZOxknL0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    libelf
+    libpcap
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "DYNAMIPS_CODE" "stable")
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Cisco router emulator";
+    longDescription = ''
+      Dynamips is an emulator computer program that was written to emulate Cisco
+      routers.
+    '';
+    homepage = "https://github.com/GNS3/dynamips";
+    changelog = "https://github.com/GNS3/dynamips/releases/tag/v${version}";
+    license = licenses.gpl2Plus;
+    mainProgram = "dynamips";
+    maintainers = with maintainers; [ primeos ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66b9c28eeff2..17f42e60209a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2545,8 +2545,6 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) AudioUnit Carbon Cocoa;
   };
 
-  dynamips = callPackage ../applications/emulators/dynamips { };
-
   fceux = libsForQt5.callPackage ../applications/emulators/fceux { };
 
   firebird-emu = libsForQt5.callPackage ../applications/emulators/firebird-emu { };

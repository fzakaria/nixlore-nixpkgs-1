From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ayatana-ido: move to pkgs/by-name
Date: Sun, 01 Sep 2024 12:15:49 +0000
Message-ID: <338790.patch.37e443af61dc@nixpkgs.nixlore.dev>
In-Reply-To: <338790@nixpkgs.nixlore.dev>
References: <338790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338790/commits/37e443af61dcbd8939e873ff9ae775ef2e1febec
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayatana-ido/package.nix       | 39 +++++++++++++++++++
 .../libraries/ayatana-ido/default.nix         | 29 --------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/ay/ayatana-ido/package.nix
 delete mode 100644 pkgs/development/libraries/ayatana-ido/default.nix

diff --git a/pkgs/by-name/ay/ayatana-ido/package.nix b/pkgs/by-name/ay/ayatana-ido/package.nix
new file mode 100644
index 000000000000..bef38a42a476
--- /dev/null
+++ b/pkgs/by-name/ay/ayatana-ido/package.nix
@@ -0,0 +1,39 @@
+{
+  cmake,
+  fetchFromGitHub,
+  gtk3,
+  lib,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ayatana-ido";
+  version = "0.10.3";
+
+  src = fetchFromGitHub {
+    owner = "AyatanaIndicators";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-WEPW9BstDv2k/5dTEDQza3eOQ9bd6CEVvmd817sEPAs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ gtk3 ];
+
+  meta = with lib; {
+    description = "Ayatana Display Indicator Objects";
+    homepage = "https://github.com/AyatanaIndicators/ayatana-ido";
+    changelog = "https://github.com/AyatanaIndicators/ayatana-ido/blob/${version}/ChangeLog";
+    license = [
+      licenses.lgpl3Plus
+      licenses.lgpl21Plus
+    ];
+    maintainers = [ maintainers.nickhu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/ayatana-ido/default.nix b/pkgs/development/libraries/ayatana-ido/default.nix
deleted file mode 100644
index af3476ce1a69..000000000000
--- a/pkgs/development/libraries/ayatana-ido/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub
-, pkg-config, cmake
-, gtk3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ayatana-ido";
-  version = "0.10.3";
-
-  src = fetchFromGitHub {
-    owner = "AyatanaIndicators";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-WEPW9BstDv2k/5dTEDQza3eOQ9bd6CEVvmd817sEPAs=";
-  };
-
-  nativeBuildInputs = [ pkg-config cmake ];
-
-  buildInputs = [ gtk3 ];
-
-  meta = with lib; {
-    description = "Ayatana Display Indicator Objects";
-    homepage = "https://github.com/AyatanaIndicators/ayatana-ido";
-    changelog = "https://github.com/AyatanaIndicators/ayatana-ido/blob/${version}/ChangeLog";
-    license = [ licenses.lgpl3Plus licenses.lgpl21Plus ];
-    maintainers = [ maintainers.nickhu ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1352af0af5c4..1d2cff810b40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19437,8 +19437,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreAudio AudioToolbox;
   };
 
-  ayatana-ido = callPackage ../development/libraries/ayatana-ido { };
-
   ayatana-webmail = callPackage ../applications/networking/mailreaders/ayatana-webmail { };
 
   azmq = callPackage ../development/libraries/azmq { };

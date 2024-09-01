From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libayatana-indicator: move to pkgs/by-name
Date: Sun, 01 Sep 2024 12:15:51 +0000
Message-ID: <338790.patch.9baa4280ed94@nixpkgs.nixlore.dev>
In-Reply-To: <338790@nixpkgs.nixlore.dev>
References: <338790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338790/commits/9baa4280ed94f4e169fa4718fe56e416d42c40e5
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libayatana-indicator/package.nix       | 39 +++++++++++++++++++
 .../libayatana-indicator/default.nix          | 32 ---------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/li/libayatana-indicator/package.nix
 delete mode 100644 pkgs/development/libraries/libayatana-indicator/default.nix

diff --git a/pkgs/by-name/li/libayatana-indicator/package.nix b/pkgs/by-name/li/libayatana-indicator/package.nix
new file mode 100644
index 000000000000..9e6f58ca7527
--- /dev/null
+++ b/pkgs/by-name/li/libayatana-indicator/package.nix
@@ -0,0 +1,39 @@
+{
+  ayatana-ido,
+  cmake,
+  fetchFromGitHub,
+  gtk3,
+  lib,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libayatana-indicator";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "AyatanaIndicators";
+    repo = "libayatana-indicator";
+    rev = version;
+    sha256 = "sha256-OsguZ+jl274uPSCTFHq/ZwUE3yHR7MlUPHCpfmn1F7A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ gtk3 ];
+
+  propagatedBuildInputs = [ ayatana-ido ];
+
+  meta = with lib; {
+    description = "Ayatana Indicators Shared Library";
+    homepage = "https://github.com/AyatanaIndicators/libayatana-indicator";
+    changelog = "https://github.com/AyatanaIndicators/libayatana-indicator/blob/${version}/ChangeLog";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.nickhu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libayatana-indicator/default.nix b/pkgs/development/libraries/libayatana-indicator/default.nix
deleted file mode 100644
index 0cadea9f9902..000000000000
--- a/pkgs/development/libraries/libayatana-indicator/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchFromGitHub, lib
-, pkg-config, cmake
-, gtk3
-, ayatana-ido
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libayatana-indicator";
-  version = "0.9.4";
-
-  src = fetchFromGitHub {
-    owner = "AyatanaIndicators";
-    repo = "libayatana-indicator";
-    rev = version;
-    sha256 = "sha256-OsguZ+jl274uPSCTFHq/ZwUE3yHR7MlUPHCpfmn1F7A=";
-  };
-
-  nativeBuildInputs = [ pkg-config cmake ];
-
-  buildInputs = [ gtk3 ];
-
-  propagatedBuildInputs = [ ayatana-ido ];
-
-  meta = with lib; {
-    description = "Ayatana Indicators Shared Library";
-    homepage = "https://github.com/AyatanaIndicators/libayatana-indicator";
-    changelog = "https://github.com/AyatanaIndicators/libayatana-indicator/blob/${version}/ChangeLog";
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.nickhu ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d2cff810b40..66c4c0b7a525 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21627,8 +21627,6 @@ with pkgs;
   libindicator-gtk3 = libindicator.override { gtkVersion = "3"; };
   libindicator = callPackage ../development/libraries/libindicator { };
 
-  libayatana-indicator = callPackage ../development/libraries/libayatana-indicator { };
-
   libinotify-kqueue = callPackage ../development/libraries/libinotify-kqueue { };
 
   libiodbc = callPackage ../development/libraries/libiodbc {

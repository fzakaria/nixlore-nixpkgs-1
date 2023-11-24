From: "Jake Arkinstall" <65358059+jake-arkinstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Address suggestions by @sikmir
Date: Fri, 24 Nov 2023 17:42:28 +0000
Message-ID: <269686.patch.0c8d85e58c89@nixpkgs.nixlore.dev>
In-Reply-To: <269686@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686/commits/0c8d85e58c89612ea12686b852dfea7c91a4c446
X-GitHub-Login: jake-arkinstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set wfview to 1.64 rather than the latest commit as suggested, and used
libsForQt5.callPackage rather than callPackage.
---
 pkgs/applications/radio/wfview/default.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix            |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/radio/wfview/default.nix b/pkgs/applications/radio/wfview/default.nix
index 52ffebe870ef..8bc19b3e7383 100644
--- a/pkgs/applications/radio/wfview/default.nix
+++ b/pkgs/applications/radio/wfview/default.nix
@@ -1,12 +1,13 @@
 { stdenv, lib, fetchFromGitLab, qcustomplot, qt5, libopus, eigen, portaudio
 , rtaudio, hidapi, udev, pulseaudio }:
-stdenv.mkDerivation {
-  name = "wfview";
+stdenv.mkDerivation rec {
+  pname = "wfview";
+  version = "1.64";
   src = fetchFromGitLab {
     owner = "eliggett";
     repo = "wfview";
-    rev = "b68874d32878278e6e84668aaa44534255e7e1f5";
-    sha256 = "fCb7KSHv7J8DHfr4KYUeaR1lbqaI6IYTvU2O8/iejuQ=";
+    rev = "v${version}";
+    sha256 = "QdrCji+gktrWfJKf9+yPkmdzfXOMIh4lwG2JA8WVUT8=";
   };
   patches = [ ./remove-syscalls.patch ];
   nativeBuildInputs = [ qt5.qmake qt5.wrapQtAppsHook ];
@@ -36,7 +37,6 @@ stdenv.mkDerivation {
     mkdir -p $out/usr/share/wfview/stylesheets;
     cp $src/resources/wfview.desktop $out/usr/share/applications;
     cp $src/resources/wfview.png $out/usr/share/icons/hicolor/256x256/apps;
-    cp $src/resources/org.wfview.wfview.metainfo.xml $out/usr/share/metainfo;
     cp -r $src/qdarkstyle $out/usr/share/wfview/stylesheets;
   '';
   qmakeFlags = [ "../wfview.pro" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 082cc72c51e8..90ca60a46c34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31853,7 +31853,7 @@ with pkgs;
 
   welle-io = libsForQt5.callPackage ../applications/radio/welle-io { };
 
-  wfview = callPackage ../applications/radio/wfview { };
+  wfview = libsForQt5.callPackage ../applications/radio/wfview { };
 
   wireshark = qt6Packages.callPackage ../applications/networking/sniffers/wireshark {
     inherit (darwin.apple_sdk_11_0.frameworks) ApplicationServices SystemConfiguration;
@@ -34899,7 +34899,7 @@ with pkgs;
 
   qcomicbook = libsForQt5.callPackage ../applications/graphics/qcomicbook { };
 
-  qcustomplot = callPackage ../applications/graphics/qcustomplot { };
+  qcustomplot = libsForQt5.callPackage ../applications/graphics/qcustomplot { };
 
   qelectrotech = libsForQt5.callPackage ../applications/misc/qelectrotech { };
 

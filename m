From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] qgroundcontrol: switch to using libsForQt5
Date: Thu, 05 Sep 2024 18:16:52 +0000
Message-ID: <339867.patch.5bffe8d9b592@nixpkgs.nixlore.dev>
In-Reply-To: <339867@nixpkgs.nixlore.dev>
References: <339867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339867/commits/5bffe8d9b592aa371880714f746a0de5c0d924cc
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qg/qgroundcontrol/package.nix | 28 +++++++---------------
 pkgs/top-level/all-packages.nix            |  2 --
 2 files changed, 9 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index abaf015764aa..b27e6bb51b4a 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -3,28 +3,17 @@
   stdenv,
   fetchFromGitHub,
   SDL2,
-  qtbase,
-  qtcharts,
-  qtlocation,
-  qtserialport,
-  qtsvg,
-  qtquickcontrols2,
-  qtgraphicaleffects,
-  qtspeech,
-  qtx11extras,
-  qmake,
-  qttools,
+  libsForQt5,
   gst_all_1,
   wayland,
   pkg-config,
-  wrapQtAppsHook,
 }:
 
 stdenv.mkDerivation rec {
   pname = "qgroundcontrol";
   version = "4.4.2";
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with libsForQt5; [
     qtbase
     qtcharts
     qtlocation
@@ -46,12 +35,13 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [ SDL2 ] ++ gstInputs ++ propagatedBuildInputs;
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-    qttools
-    wrapQtAppsHook
-  ];
+  nativeBuildInputs =
+    [ pkg-config ]
+    ++ (with libsForQt5; [
+      qmake
+      qttools
+      wrapQtAppsHook
+    ]);
 
   preConfigure = ''
     mkdir build
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00b0bd079710..facc5b1fb2ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32787,8 +32787,6 @@ with pkgs;
 
   wrapQemuBinfmtP = callPackage ../applications/virtualization/qemu/binfmt-p-wrapper.nix { };
 
-  qgroundcontrol = libsForQt5.callPackage ../by-name/qg/qgroundcontrol/package.nix { };
-
   qjackctl = libsForQt5.callPackage ../applications/audio/qjackctl { };
 
   qimgv = libsForQt5.callPackage ../applications/graphics/qimgv { };

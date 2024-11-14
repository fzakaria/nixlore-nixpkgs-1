From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kemai: format
Date: Thu, 14 Nov 2024 11:50:12 +0000
Message-ID: <355892.patch.7f6c6ea21e3b@nixpkgs.nixlore.dev>
In-Reply-To: <355892@nixpkgs.nixlore.dev>
References: <355892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355892/commits/7f6c6ea21e3bc4f4055f570192798cd1b79d5ba8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kemai/default.nix | 40 +++++++++++++-----------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/misc/kemai/default.nix b/pkgs/applications/misc/kemai/default.nix
index 7ad3afc16ce5..3c80d820a129 100644
--- a/pkgs/applications/misc/kemai/default.nix
+++ b/pkgs/applications/misc/kemai/default.nix
@@ -1,19 +1,20 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, cmake
-, magic-enum
-, range-v3
-, spdlog
-, qtbase
-, qtconnectivity
-, qttools
-, qtlanguageserver
-, qtwayland
-, wrapQtAppsHook
-, libXScrnSaver
-, nix-update-script
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  magic-enum,
+  range-v3,
+  spdlog,
+  qtbase,
+  qtconnectivity,
+  qttools,
+  qtlanguageserver,
+  qtwayland,
+  wrapQtAppsHook,
+  libXScrnSaver,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -52,7 +53,10 @@ stdenv.mkDerivation rec {
     "-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"
   ];
 
-  nativeBuildInputs = [ cmake wrapQtAppsHook ];
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
@@ -63,7 +67,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/AlexandrePTJ/kemai";
     license = licenses.mit;
     maintainers = with maintainers; [ poelzi ];
-    platforms   = platforms.unix;
+    platforms = platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "Kemai";
   };

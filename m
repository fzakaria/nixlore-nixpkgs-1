From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlroots: clear up
Date: Thu, 26 Sep 2024 12:26:47 +0000
Message-ID: <344635.patch.e0c1131f01d6@nixpkgs.nixlore.dev>
In-Reply-To: <344635@nixpkgs.nixlore.dev>
References: <344635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344635/commits/e0c1131f01d67a443e75c263b793b9ca5a8e9dd9
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/default.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index a219181feaed..4855e6a4b220 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -72,10 +72,14 @@ let
         pkg-config
         wayland-scanner
         glslang
+        hwdata
       ] ++ extraNativeBuildInputs;
 
       buildInputs =
         [
+          ffmpeg
+          libliftoff
+          libdisplay-info
           libGL
           libcap
           libinput
@@ -149,26 +153,12 @@ rec {
   wlroots_0_17 = generic {
     version = "0.17.4";
     hash = "sha256-AzmXf+HMX/6VAr0LpfHwfmDB9dRrrLQHt7l35K98MVo=";
-    extraNativeBuildInputs = [
-      hwdata
-    ];
-    extraBuildInputs = [
-      ffmpeg
-      libliftoff
-      libdisplay-info
-    ];
   };
 
   wlroots_0_18 = generic {
     version = "0.18.2";
     hash = "sha256-vKvMWRPPJ4PRKWVjmKKCdNSiqsQm+uQBoBnBUFElLNA=";
-    extraNativeBuildInputs = [
-      hwdata
-    ];
     extraBuildInputs = [
-      ffmpeg
-      libliftoff
-      libdisplay-info
       lcms2
     ];
   };

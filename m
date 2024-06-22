From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] orca-slicer: 2.0.0 -> 2.1.0
Date: Sat, 22 Jun 2024 07:04:06 +0000
Message-ID: <321685.patch.29be1cc23095@nixpkgs.nixlore.dev>
In-Reply-To: <321685@nixpkgs.nixlore.dev>
References: <321685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321685/commits/29be1cc23095973a86e14da81a9e94c356401d3b
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SoftFever/OrcaSlicer/compare/v2.0.0...v2.1.0
---
 pkgs/applications/misc/bambu-studio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index 1c2be45b6602..504f575583d8 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -46,6 +46,7 @@
   withSystemd ? stdenv.isLinux,
 }:
 let
+  opencv_gtk = opencv.override (old : { enableGtk2 = true; });
   opencascade-occt = opencascade-occt_7_6;
   wxGTK31' = wxGTK31.overrideAttrs (old: {
     configureFlags = old.configureFlags ++ [
@@ -108,7 +109,7 @@ stdenv.mkDerivation rec {
     mpfr
     nlopt
     opencascade-occt
-    opencv
+    opencv_gtk
     openvdb_tbb_2021_8
     pcre
     tbb_2021_11

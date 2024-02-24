From: "Jeremiah S" <owner@arouzing.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bambu-studio: add gst-plugins-good (#274383)
Date: Sat, 24 Feb 2024 17:56:17 +0000
Message-ID: <291203.patch.33cf3264afd1@nixpkgs.nixlore.dev>
In-Reply-To: <291203@nixpkgs.nixlore.dev>
References: <291203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291203/commits/33cf3264afd1b142747255ff9a9d5c82d35b4226
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86d4d1ad174b228b0a56e639b20abc11bc30ac0b)
---
 pkgs/applications/misc/bambu-studio/default.nix | 2 ++
 pkgs/top-level/all-packages.nix                 | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index e646e2c821a8..1de4a02254e3 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -24,6 +24,7 @@
 , gstreamer
 , gst-plugins-base
 , gst-plugins-bad
+, gst-plugins-good
 , gtest
 , gtk3
 , hicolor-icon-theme
@@ -90,6 +91,7 @@ stdenv.mkDerivation rec {
     gstreamer
     gst-plugins-base
     gst-plugins-bad
+    gst-plugins-good
     gtk3
     hicolor-icon-theme
     ilmbase
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a2bb9c483eb..809f2feaf694 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35525,7 +35525,7 @@ with pkgs;
   super-slicer-latest = super-slicer.latest;
 
   bambu-studio = callPackage ../applications/misc/bambu-studio {
-    inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad;
+    inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad gst-plugins-good;
 
     glew = glew-egl;
 

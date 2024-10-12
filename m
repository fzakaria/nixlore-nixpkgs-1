From: "Dany Sluijk" <me@dany.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bambu-studio: explicitly define webkitgtk version
Date: Sat, 12 Oct 2024 13:27:04 +0000
Message-ID: <348091.patch.4117c7f7b143@nixpkgs.nixlore.dev>
In-Reply-To: <348091@nixpkgs.nixlore.dev>
References: <348091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348091/commits/4117c7f7b143d14de2f9dfbd86ed5e1936634dbb
X-GitHub-Login: dsluijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bambu-studio/default.nix     | 4 ++--
 pkgs/applications/misc/bambu-studio/orca-slicer.nix | 1 -
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index 47bcc82a20cf..481f36571706 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -37,7 +37,7 @@
   pcre,
   systemd,
   tbb_2021_11,
-  webkitgtk,
+  webkitgtk_4_0,
   wxGTK31,
   xorg,
   withSystemd ? stdenv.hostPlatform.isLinux,
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
     openvdb'
     pcre
     tbb_2021_11
-    webkitgtk
+    webkitgtk_4_0
     wxGTK'
     xorg.libX11
     opencv
diff --git a/pkgs/applications/misc/bambu-studio/orca-slicer.nix b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
index 9f52f7de4260..db86a8c40815 100644
--- a/pkgs/applications/misc/bambu-studio/orca-slicer.nix
+++ b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   bambu-studio,
-  opencv,
 }:
 bambu-studio.overrideAttrs (
   finalAttrs: previousAttrs: {

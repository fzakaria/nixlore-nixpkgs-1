From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mpvScripts: move it under mpv
Date: Mon, 15 Apr 2024 19:32:08 +0000
Message-ID: <304349.patch.411126e1250f@nixpkgs.nixlore.dev>
In-Reply-To: <304349@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349/commits/411126e1250f3ce49de6c118247eafe15af7b603
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 1 +
 pkgs/top-level/all-packages.nix         | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 2e0ed7e1f92c..ac458e807367 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -259,6 +259,7 @@ in stdenv'.mkDerivation (finalAttrs: {
     ;
 
     wrapper = callPackage ./wrapper.nix { };
+    scripts = callPackage ./scripts { };
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 175aab8601a7..a73b20fc372b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32945,12 +32945,12 @@ with pkgs;
   # Wrap avoiding rebuild
   mpv = mpv-unwrapped.wrapper { mpv = mpv-unwrapped; };
 
+  mpvScripts = mpv-unwrapped.scripts;
+
   shaka-packager = callPackage ../applications/video/shaka-packager { };
 
   mpvpaper = callPackage ../tools/wayland/mpvpaper { };
 
-  mpvScripts = callPackage ../applications/video/mpv/scripts { };
-
   open-in-mpv = callPackage ../applications/video/open-in-mpv { };
 
   mpv-shim-default-shaders = callPackage ../applications/video/mpv-shim-default-shaders { };

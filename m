From: "caryoscelus" <caryoscelus@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cataclysm-bn-git: 2024-10-18 -> 2025-05-14
Date: Tue, 22 Oct 2024 11:14:25 +0000
Message-ID: <350460.patch.6350aab2d806@nixpkgs.nixlore.dev>
In-Reply-To: <350460@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460/commits/6350aab2d806974c958e766b8a359390bea58987
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add sqlite as dependency & patch out dangling symlinks
---
 pkgs/games/cataclysm-dda/bn-git.nix            | 18 ++++++++++++------
 pkgs/games/cataclysm-dda/common.nix            |  2 ++
 pkgs/games/cataclysm-dda/default.nix           |  4 +---
 .../cataclysm-dda/delete-dangling-readme.patch | 18 ++++++++++++++++++
 4 files changed, 33 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/games/cataclysm-dda/delete-dangling-readme.patch

diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
index f6b39f4305b5..9f9d1171771c 100644
--- a/pkgs/games/cataclysm-dda/bn-git.nix
+++ b/pkgs/games/cataclysm-dda/bn-git.nix
@@ -1,17 +1,17 @@
-{ lib, callPackage, CoreFoundation, fetchFromGitHub, fetchpatch, pkgs, wrapCDDA, attachPkgs
-, tiles ? true, Cocoa
+{ lib, callPackage, fetchFromGitHub, fetchpatch, pkgs, wrapCDDA, attachPkgs
+, tiles ? true
 , debug ? false
 , useXdgDir ? false
-, version ? "2024-10-18"
-, rev ? "551c7279dafe1d283c3ef2779cb335b855e6bc59"
-, sha256 ? "sha256-1xXTGNjLma5++xIEf9n98lPAZZ+nJ7TPMS6S5n4PSzs="
+, version ? "2025-05-14"
+, rev ? "5fe71bf02f544436e0f218ed53f4a4f0f560be6b"
+, sha256 ? "sha256-hfeHrvZjo7ttLG4SQmlJ//xUt8wUU9DY1K9FrVpZKGA="
 }:
 
 let
   desktopFilePath = "";
 
   common = callPackage ./common.nix {
-    inherit CoreFoundation tiles Cocoa debug useXdgDir desktopFilePath;
+    inherit tiles debug useXdgDir desktopFilePath;
   };
 
   self = common.overrideAttrs (common: rec {
@@ -24,6 +24,12 @@ let
       inherit rev sha256;
     };
 
+    patches = [
+      # Unfortunately some READMEs in data are symlinks to doc which is not included
+      # resulting in dangling symlinks breaking build
+      ./delete-dangling-readme.patch
+    ];
+
     makeFlags = common.makeFlags ++ [
       "VERSION=git-${version}-${lib.substring 0 8 src.rev}"
     ];
diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index 60e0fed6b520..d30b3a45d822 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -4,6 +4,7 @@
   runtimeShell,
   pkg-config,
   gettext,
+  sqlite,
   ncurses,
   tiles,
   SDL2,
@@ -24,6 +25,7 @@ let
   commonDeps = [
     gettext
     zlib
+    sqlite
   ];
 
   cursesDeps = commonDeps ++ [ ncurses ];
diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 5398b1298e16..37f05f5f72ef 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -16,9 +16,7 @@ let
   };
 
   bn-git = rec {
-    tiles = callPackage ./bn-git.nix {
-      inherit (darwin.apple_sdk.frameworks) CoreFoundation Cocoa;
-    };
+    tiles = callPackage ./bn-git.nix { };
 
     curses = tiles.override { tiles = false; };
   };
diff --git a/pkgs/games/cataclysm-dda/delete-dangling-readme.patch b/pkgs/games/cataclysm-dda/delete-dangling-readme.patch
new file mode 100644
index 000000000000..e060fc85d9c4
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/delete-dangling-readme.patch
@@ -0,0 +1,18 @@
+diff --git a/data/json/external_tileset/README.md b/data/json/external_tileset/README.md
+deleted file mode 120000
+index f3a135e..0000000
+--- a/data/json/external_tileset/README.md
++++ /dev/null
+@@ -1,1 +0,0 @@
+-../../../doc/src/content/docs/en/mod/json/reference/graphics/external_tileset.md
+\ No newline at end of file
+
+diff --git a/data/json/mapgen/lab/README.md b/data/json/mapgen/lab/README.md
+deleted file mode 120000
+index f3f0718..0000000
+--- a/data/json/mapgen/lab/README.md
++++ /dev/null
+@@ -1 +0,0 @@
+-../../../../doc/src/content/docs/en/mod/json/guides/map/lab.md
+\ No newline at end of file
+

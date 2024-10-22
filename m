From: "caryoscelus" <caryoscelus@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cataclysm-bn-git: init at 551c7279dafe1d283c3ef2779cb335b855e6bc59
Date: Tue, 22 Oct 2024 11:14:23 +0000
Message-ID: <350460.patch.4ec2d22ba838@nixpkgs.nixlore.dev>
In-Reply-To: <350460@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460/commits/4ec2d22ba83876e778d8ef3ad40c3e997668ff9c
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Cataclysm: Bright Nights, a fork/variant of Cataclysm: Dark Days Ahead
This adds git version, stable to be added later
---
 pkgs/games/cataclysm-dda/bn-git.nix  | 38 ++++++++++++++++++++++++++++
 pkgs/games/cataclysm-dda/common.nix  |  7 ++---
 pkgs/games/cataclysm-dda/default.nix | 11 +++++++-
 pkgs/games/cataclysm-dda/git.nix     |  1 +
 pkgs/games/cataclysm-dda/stable.nix  |  1 +
 pkgs/games/cataclysm-dda/wrapper.nix |  4 +--
 pkgs/top-level/all-packages.nix      |  2 ++
 7 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/games/cataclysm-dda/bn-git.nix

diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
new file mode 100644
index 000000000000..f6b39f4305b5
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/bn-git.nix
@@ -0,0 +1,38 @@
+{ lib, callPackage, CoreFoundation, fetchFromGitHub, fetchpatch, pkgs, wrapCDDA, attachPkgs
+, tiles ? true, Cocoa
+, debug ? false
+, useXdgDir ? false
+, version ? "2024-10-18"
+, rev ? "551c7279dafe1d283c3ef2779cb335b855e6bc59"
+, sha256 ? "sha256-1xXTGNjLma5++xIEf9n98lPAZZ+nJ7TPMS6S5n4PSzs="
+}:
+
+let
+  desktopFilePath = "";
+
+  common = callPackage ./common.nix {
+    inherit CoreFoundation tiles Cocoa debug useXdgDir desktopFilePath;
+  };
+
+  self = common.overrideAttrs (common: rec {
+    pname = "cataclysm-bn-git";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "cataclysmbnteam";
+      repo = "Cataclysm-BN";
+      inherit rev sha256;
+    };
+
+    makeFlags = common.makeFlags ++ [
+      "VERSION=git-${version}-${lib.substring 0 8 src.rev}"
+    ];
+
+    meta = common.meta // {
+      maintainers = with lib.maintainers;
+      common.meta.maintainers ++ [ rardiol ];
+    };
+  });
+in
+
+attachPkgs pkgs self
diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index 268f5d5256d2..b0a3dfb7e382 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -2,6 +2,7 @@
 , tiles, SDL2, SDL2_image, SDL2_mixer, SDL2_ttf, freetype, Cocoa
 , debug
 , useXdgDir
+, desktopFilePath
 }:
 
 let
@@ -13,10 +14,10 @@ let
   tilesDeps = [ SDL2 SDL2_image SDL2_mixer SDL2_ttf freetype ]
     ++ optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
 
-  patchDesktopFile = ''
-    substituteInPlace $out/share/applications/org.cataclysmdda.CataclysmDDA.desktop \
+  patchDesktopFile = if desktopFilePath != "" then ''
+    substituteInPlace ${desktopFilePath} \
       --replace "Exec=cataclysm-tiles" "Exec=$out/bin/cataclysm-tiles"
-  '';
+  '' else '''';
 
   installMacOSAppLauncher = ''
     app=$out/Applications/Cataclysm.app
diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 1649cd031a4b..a69b7105116f 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -19,6 +19,14 @@ let
     curses = tiles.override { tiles = false; };
   };
 
+  bn-git = rec {
+    tiles = callPackage ./bn-git.nix {
+      inherit (darwin.apple_sdk.frameworks) CoreFoundation Cocoa;
+    };
+
+    curses = tiles.override { tiles = false; };
+  };
+
   lib = callPackage ./lib.nix {};
 
   pkgs = callPackage ./pkgs {};
@@ -27,7 +35,8 @@ let
     inherit
     callPackage
     stable
-    git;
+    git
+    bn-git;
 
     inherit (lib)
     buildMod
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 495d5f97fb09..2d3063fbcf89 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -10,6 +10,7 @@
 let
   common = callPackage ./common.nix {
     inherit CoreFoundation tiles Cocoa debug useXdgDir;
+    desktopFilePath = "$out/share/applications/org.cataclysmdda.CataclysmDDA.desktop";
   };
 
   self = common.overrideAttrs (common: rec {
diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
index 5c3ccb4bf287..4453e91d040a 100644
--- a/pkgs/games/cataclysm-dda/stable.nix
+++ b/pkgs/games/cataclysm-dda/stable.nix
@@ -15,6 +15,7 @@
 let
   common = callPackage ./common.nix {
     inherit CoreFoundation tiles Cocoa debug useXdgDir;
+    desktopFilePath = "$out/share/applications/org.cataclysmdda.CataclysmDDA.desktop";
   };
 
   self = common.overrideAttrs (common: rec {
diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
index 28189fa7375a..1f9037099df4 100644
--- a/pkgs/games/cataclysm-dda/wrapper.nix
+++ b/pkgs/games/cataclysm-dda/wrapper.nix
@@ -1,4 +1,4 @@
-{ lib, symlinkJoin, makeWrapper }:
+{ lib, symlinkJoin, makeWrapper, desktopFilePath }:
 
 unwrapped:
 
@@ -36,7 +36,7 @@ else symlinkJoin {
         mv "''${1}.bk" "$1"
         sed -i "$1" -e "s,${builtins.storeDir}/.\+\(/bin/cataclysm-tiles\),$out\1,"
     }
-    for script in "$out/share/applications/cataclysm-dda.desktop" \
+    for script in "${desktopFilePath}" \
                   "$out/Applications/Cataclysm.app/Contents/MacOS/Cataclysm.sh"
     do
         if [ -e "$script" ]; then
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7f8ed8d05a5..b2ab1e9efb4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34396,6 +34396,8 @@ with pkgs;
 
   cataclysm-dda-git = cataclysmDDA.git.tiles;
 
+  cataclysm-bn-git = cataclysmDDA.bn-git.tiles;
+
   cbonsai = callPackage ../games/cbonsai { };
 
   cdogs-sdl = callPackage ../games/cdogs-sdl { };

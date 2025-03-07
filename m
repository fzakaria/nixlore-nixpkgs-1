From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] quake3: Inherit wrapper attributes from ioquake3 and the used pak file
Date: Fri, 07 Mar 2025 20:30:56 +0000
Message-ID: <388021.patch.1824b615d147@nixpkgs.nixlore.dev>
In-Reply-To: <388021@nixpkgs.nixlore.dev>
References: <388021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388021/commits/1824b615d147cf14fd95b8ff6db71890f55cc710
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it much shorter to use, as the first set of pak files can
provide the description, and the used ioquake3 can provide the supported
platforms.
---
 pkgs/games/quake3/content/demo.nix    | 14 +++++++++++++-
 pkgs/games/quake3/wrapper/default.nix | 12 +++++++++---
 pkgs/top-level/all-packages.nix       |  5 +++--
 3 files changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/quake3/content/demo.nix b/pkgs/games/quake3/content/demo.nix
index 9b3b4d06245b..678f582bb3b9 100644
--- a/pkgs/games/quake3/content/demo.nix
+++ b/pkgs/games/quake3/content/demo.nix
@@ -26,7 +26,19 @@ stdenv.mkDerivation {
   preferLocalBuild = true;
 
   meta = with lib; {
-    description = "Quake 3 Arena demo content";
+    description = "Demo of Quake 3 Arena, a classic first-person shooter";
+    longDescription = ''
+      Quake III Arena and it's demo don't offer current wide screen resolutions in the menu.
+
+      To switch to such a resolution, you will have to enter something like this in the quake console (invoke with ~ by default)
+
+      r_mode -1; r_customwidth 1920; r_customheight 1080; r_fullscreen 1; vid_restart
+
+      Or call the quake commandline with these parameters
+
+      $ quake3 +set r_mode -1 +set r_customwidth 1920 +set r_customheight 1080 +set r_fullscreen 1 +vid_restart
+    '';
+    homepage = "https://www.idsoftware.com/";
     license = licenses.unfreeRedistributable;
     platforms = platforms.all;
     maintainers = with maintainers; [ abbradar ];
diff --git a/pkgs/games/quake3/wrapper/default.nix b/pkgs/games/quake3/wrapper/default.nix
index 7c9ed86f9f31..ce29fcbb9729 100644
--- a/pkgs/games/quake3/wrapper/default.nix
+++ b/pkgs/games/quake3/wrapper/default.nix
@@ -9,7 +9,6 @@
 
 {
   paks,
-  name ? (lib.head paks).name,
   pname ? (lib.head paks).pname,
   version ? (lib.head paks).version,
   description ? "",
@@ -27,7 +26,8 @@ let
 
 in
 stdenv.mkDerivation {
-  name = "${name}-${ioquake3.name}";
+  pname = "${pname}-${ioquake3.name}";
+  inherit version;
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -65,6 +65,12 @@ stdenv.mkDerivation {
     '';
 
   meta = {
-    inherit description;
+    inherit ((lib.head paks).meta)
+      description
+      longDescription
+      homepage
+      license
+      ;
+    inherit (ioquake3.meta) platforms;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab8bf52944fc..82c84d5f22e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15176,11 +15176,12 @@ with pkgs;
   quake3wrapper = callPackage ../games/quake3/wrapper { };
 
   quake3demo = quake3wrapper {
-    name = "quake3-demo-${lib.getVersion quake3demodata}";
     pname = "quake3-demo";
-    description = "Demo of Quake 3 Arena, a classic first-person shooter";
     paks = [
+      quake3demodata
       quake3pointrelease
+    ];
+  };
       quake3demodata
     ];
   };

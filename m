From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] timeshift: sort dependencies alphabetically
Date: Sat, 07 Dec 2024 16:06:11 +0000
Message-ID: <362860.patch.a87ecf13877b@nixpkgs.nixlore.dev>
In-Reply-To: <362860@nixpkgs.nixlore.dev>
References: <362860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362860/commits/a87ecf13877b92c53c64dfa99b772969e5f534f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f25c11670721aad8d2e71aa42ffae3ce6e35609e)
---
 .../applications/backup/timeshift/default.nix | 26 +++++++++----------
 .../applications/backup/timeshift/wrapper.nix |  2 +-
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/backup/timeshift/default.nix b/pkgs/applications/backup/timeshift/default.nix
index 9f550af44881..9c6de88703b3 100644
--- a/pkgs/applications/backup/timeshift/default.nix
+++ b/pkgs/applications/backup/timeshift/default.nix
@@ -1,28 +1,28 @@
 {
   callPackage,
-  timeshift-unwrapped,
-  rsync,
+  btrfs-progs,
   coreutils,
-  mount,
-  umount,
-  psmisc,
   cron,
-  btrfs-progs,
   grubPackage,
+  mount,
+  psmisc,
+  rsync,
+  timeshift-unwrapped,
+  umount,
 }:
 let
   timeshift-wrapper = callPackage ./wrapper.nix { };
 in
-(timeshift-wrapper timeshift-unwrapped ([
-  rsync
+(timeshift-wrapper timeshift-unwrapped [
+  btrfs-progs
   coreutils
-  mount
-  umount
-  psmisc
   cron
-  btrfs-progs
   grubPackage
-])).overrideAttrs
+  mount
+  psmisc
+  rsync
+  umount
+]).overrideAttrs
   (oldAttrs: {
     meta = oldAttrs.meta // {
       description = oldAttrs.meta.description;
diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
index 0769ee957642..5bbfffb94d46 100644
--- a/pkgs/applications/backup/timeshift/wrapper.nix
+++ b/pkgs/applications/backup/timeshift/wrapper.nix
@@ -15,8 +15,8 @@ stdenvNoCC.mkDerivation {
   dontUnpack = true;
 
   nativeBuildInputs = [
-    xorg.lndir
     wrapGAppsHook3
+    xorg.lndir
   ];
 
   installPhase = ''

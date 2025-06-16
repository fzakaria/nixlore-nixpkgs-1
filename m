From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] treewide: Rename package murmur to mumble-server
Date: Mon, 16 Jun 2025 00:47:15 +0000
Message-ID: <417105.patch.cce99250f5e6@nixpkgs.nixlore.dev>
In-Reply-To: <417105@nixpkgs.nixlore.dev>
References: <417105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417105/commits/cce99250f5e6393fc2d9d46e8927952c377677d8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Murmur, the server component of Mumble, was renamed to mumble-server a
while ago. In order to follow that decision, rename the package, adjust
the reference in the murmur Module and also add an alias.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/networking/murmur.nix    | 2 +-
 pkgs/applications/networking/mumble/default.nix | 4 ++--
 pkgs/top-level/aliases.nix                      | 1 +
 pkgs/top-level/all-packages.nix                 | 4 ++--
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index ff46a52ca17a..2bb3cf3a7e33 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -133,7 +133,7 @@ in
         description = "Host to bind to. Defaults binding on all addresses.";
       };
 
-      package = lib.mkPackageOption pkgs "murmur" { };
+      package = lib.mkPackageOption pkgs "mumble-server" { };
 
       password = lib.mkOption {
         type = lib.types.str;
diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 2b85dcdf17d1..404f2334e9e0 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -192,7 +192,7 @@ let
   server =
     source:
     generic {
-      type = "murmur";
+      type = "mumble-server";
 
       cmakeFlags =
         [
@@ -235,6 +235,6 @@ let
 in
 {
   mumble = lib.recursiveUpdate (client source) { meta.mainProgram = "mumble"; };
-  murmur = lib.recursiveUpdate (server source) { meta.mainProgram = "mumble-server"; };
+  mumble-server = lib.recursiveUpdate (server source) { meta.mainProgram = "mumble-server"; };
   overlay = overlay source;
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a8751dcf4c0c..b922fef2a12a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1313,6 +1313,7 @@ mapAliases {
   mysql-client = hiPrio mariadb.client;
   mysql = throw "'mysql' has been renamed to/replaced by 'mariadb'"; # Converted to throw 2024-10-17
   mesa_drivers = throw "'mesa_drivers' has been removed, use 'pkgs.mesa' instead."; # Converted to throw 2024-07-11
+  murmur = mumble-server;
 
   ### N ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaad152d625b..116f7bb3db0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13207,12 +13207,12 @@ with pkgs;
 
   mu-repo = python3Packages.callPackage ../applications/misc/mu-repo { };
 
-  murmur =
+  mumble-server =
     (callPackages ../applications/networking/mumble {
       avahi = avahi-compat;
       pulseSupport = config.pulseaudio or false;
       iceSupport = config.murmur.iceSupport or true;
-    }).murmur;
+    }).mumble-server;
 
   mumble =
     (callPackages ../applications/networking/mumble {

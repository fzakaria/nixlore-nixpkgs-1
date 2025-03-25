From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nextcloud: update maintainer information
Date: Tue, 25 Mar 2025 12:45:32 +0000
Message-ID: <393069.patch.d3110c953251@nixpkgs.nixlore.dev>
In-Reply-To: <393069@nixpkgs.nixlore.dev>
References: <393069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393069/commits/d3110c95325138076714de5f5d68cca388a002c4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Create a dedicated team. Before, information was inconsistent between
  e.g. tests and package, module had none at all.
* Add maintainership from us to all trivially packaged apps. This is
  only to make sure that we take care of them building and installing
  and that's about it.
---
 maintainers/team-list.nix                            | 12 ++++++++++++
 nixos/modules/services/web-apps/nextcloud.nix        |  1 +
 nixos/tests/nextcloud/basic.nix                      |  8 ++------
 .../nextcloud/with-declarative-redis-and-secrets.nix |  7 +------
 nixos/tests/nextcloud/with-mysql-and-memcached.nix   |  5 ++---
 nixos/tests/nextcloud/with-objectstore.nix           |  7 +------
 nixos/tests/nextcloud/with-postgresql-and-redis.nix  |  7 +------
 pkgs/build-support/fetchnextcloudapp/default.nix     |  3 ++-
 pkgs/servers/nextcloud/default.nix                   |  8 +-------
 pkgs/servers/nextcloud/packages/default.nix          |  1 +
 10 files changed, 24 insertions(+), 35 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 199e2ff4f751..b3d41f9b34aa 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -858,6 +858,18 @@ with lib.maintainers;
     shortName = "Vim/Neovim";
   };
 
+  nextcloud = {
+    members = [
+      bachp
+      britter
+      dotlambda
+      ma27
+    ];
+    scope = "Maintain Nextcloud, its tests and the integration of applications.";
+    shortName = "Nextcloud";
+    enableFeatureFreezePing = true;
+  };
+
   ngi = {
     members = [
       eljamm
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index ed436dad32e0..be8e741d2122 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1356,4 +1356,5 @@ in {
   ]);
 
   meta.doc = ./nextcloud.md;
+  meta.maintainers = teams.nextcloud;
 }
diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
index 9faf20a2f5ad..bd1c53ab3997 100644
--- a/nixos/tests/nextcloud/basic.nix
+++ b/nixos/tests/nextcloud/basic.nix
@@ -11,12 +11,8 @@ runTest (
   { config, lib, ... }:
   {
     inherit name;
-    meta = with lib.maintainers; {
-      maintainers = [
-        globin
-        eqyiel
-        ma27
-      ];
+    meta = {
+      maintainers = lib.teams.nextcloud.members;
     };
 
     imports = [ testBase ];
diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
index 40d231c21cac..094732a10fa6 100644
--- a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
+++ b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
@@ -14,12 +14,7 @@ runTest (
   in
   {
     inherit name;
-    meta = with lib.maintainers; {
-      maintainers = [
-        eqyiel
-        ma27
-      ];
-    };
+    meta.maintainers = lib.teams.nextcloud.members;
 
     imports = [ testBase ];
 
diff --git a/nixos/tests/nextcloud/with-mysql-and-memcached.nix b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
index 55b1e5e5695f..5b2cd4976064 100644
--- a/nixos/tests/nextcloud/with-mysql-and-memcached.nix
+++ b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
@@ -11,9 +11,8 @@ runTest (
   { config, lib, ... }:
   {
     inherit name;
-    meta = with lib.maintainers; {
-      maintainers = [ eqyiel ];
-    };
+
+    meta.maintainers = lib.teams.nextcloud.members;
 
     imports = [ testBase ];
 
diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
index 5a2a4a6fd0f1..802c070b879d 100644
--- a/nixos/tests/nextcloud/with-objectstore.nix
+++ b/nixos/tests/nextcloud/with-objectstore.nix
@@ -20,12 +20,7 @@ runTest (
   in
   {
     inherit name;
-    meta = with lib.maintainers; {
-      maintainers = [
-        onny
-        ma27
-      ];
-    };
+    meta.maintainers = lib.teams.nextcloud.members;
 
     imports = [ testBase ];
 
diff --git a/nixos/tests/nextcloud/with-postgresql-and-redis.nix b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
index 520aedf5688f..3a6b73bfe4e9 100644
--- a/nixos/tests/nextcloud/with-postgresql-and-redis.nix
+++ b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
@@ -11,12 +11,7 @@ runTest (
   { config, lib, ... }:
   {
     inherit name;
-    meta = with lib.maintainers; {
-      maintainers = [
-        eqyiel
-        ma27
-      ];
-    };
+    meta.maintainers = lib.teams.nextcloud.members;
 
     imports = [ testBase ];
 
diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
index d2c6e842a165..ccc079b70204 100644
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ b/pkgs/build-support/fetchnextcloudapp/default.nix
@@ -15,6 +15,7 @@
   patches ? [ ],
   description ? null,
   homepage ? null,
+  maintainers ? [ ],
   unpack ? false, # whether to use fetchzip rather than fetchurl
 }:
 applyPatches (
@@ -26,7 +27,7 @@ applyPatches (
         {
           license = lib.licenses.${license};
           longDescription = description;
-          inherit homepage;
+          inherit homepage maintainers;
         }
         // lib.optionalAttrs (description != null) {
           longDescription = description;
diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 72bdd6ba0800..5172a9159fe0 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -44,13 +44,7 @@ let
         changelog = "https://nextcloud.com/changelog/#${lib.replaceStrings [ "." ] [ "-" ] version}";
         description = "Sharing solution for files, calendars, contacts and more";
         homepage = "https://nextcloud.com";
-        maintainers = with lib.maintainers; [
-          schneefux
-          bachp
-          globin
-          ma27
-          britter
-        ];
+        maintainers = lib.teams.nextcloud.members;
         license = lib.licenses.agpl3Plus;
         platforms = lib.platforms.linux;
         knownVulnerabilities =
diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
index 7e0c19c5a60a..3963cf90cce2 100644
--- a/pkgs/servers/nextcloud/packages/default.nix
+++ b/pkgs/servers/nextcloud/packages/default.nix
@@ -32,6 +32,7 @@ let
           appName = pname;
           appVersion = data.version;
           license = appBaseDefs.${pname};
+          maintainers = lib.teams.nextcloud.members;
           inherit (data)
             url
             hash

From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapper: fix timeline option types
Date: Mon, 15 Jul 2024 16:49:52 +0000
Message-ID: <327418.patch.73afbeb103d9@nixpkgs.nixlore.dev>
In-Reply-To: <327418@nixpkgs.nixlore.dev>
References: <327418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327418/commits/73afbeb103d96140b4f9c5e2015eb06735a0dbd4
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These can be either an integer or a range.

Range options are necessary for `FREE_LIMIT` to take effect when used in
conjunction with `TIMELINE_LIMIT_*`.
---
 nixos/modules/services/misc/snapper.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 8cff517c56d9..870c80bcc182 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -35,6 +35,8 @@ let
     descriptionClass = "conjunction";
   };
 
+  intOrSafeStr = lib.types.either lib.types.ints.unsigned safeStr;
+
   configOptions = {
     SUBVOLUME = lib.mkOption {
       type = lib.types.path;
@@ -93,7 +95,7 @@ let
     };
 
     TIMELINE_LIMIT_HOURLY = lib.mkOption {
-      type = lib.types.int;
+      type = intOrSafeStr;
       default = 10;
       description = ''
         Limits for timeline cleanup.
@@ -101,7 +103,7 @@ let
     };
 
     TIMELINE_LIMIT_DAILY = lib.mkOption {
-      type = lib.types.int;
+      type = intOrSafeStr;
       default = 10;
       description = ''
         Limits for timeline cleanup.
@@ -109,7 +111,7 @@ let
     };
 
     TIMELINE_LIMIT_WEEKLY = lib.mkOption {
-      type = lib.types.int;
+      type = intOrSafeStr;
       default = 0;
       description = ''
         Limits for timeline cleanup.
@@ -117,7 +119,7 @@ let
     };
 
     TIMELINE_LIMIT_MONTHLY = lib.mkOption {
-      type = lib.types.int;
+      type = intOrSafeStr;
       default = 10;
       description = ''
         Limits for timeline cleanup.
@@ -125,7 +127,7 @@ let
     };
 
     TIMELINE_LIMIT_QUARTERLY = lib.mkOption {
-      type = lib.types.int;
+      type = intOrSafeStr;
       default = 0;
       description = ''
         Limits for timeline cleanup.
@@ -133,7 +135,7 @@ let
     };
 
     TIMELINE_LIMIT_YEARLY = lib.mkOption {
-      type = lib.types.int;
+      type = intOrSafeStr;
       default = 10;
       description = ''
         Limits for timeline cleanup.

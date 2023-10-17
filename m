From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sysctl: allow merging identical option definitions
Date: Tue, 17 Oct 2023 15:09:45 +0000
Message-ID: <261659.patch.0bb3ef14e1ec@nixpkgs.nixlore.dev>
In-Reply-To: <261659@nixpkgs.nixlore.dev>
References: <261659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261659/commits/0bb3ef14e1ecd06ba602e912452109db6774a17c
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/sysctl.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
index 45f25180e07b..1d8dc9ceefb8 100644
--- a/nixos/modules/config/sysctl.nix
+++ b/nixos/modules/config/sysctl.nix
@@ -1,6 +1,9 @@
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  ...
+}:
 let
-
   sysctlOption = lib.mkOptionType {
     name = "sysctl option value";
     check =
@@ -9,15 +12,11 @@ let
         checkType = x: lib.isBool x || lib.isString x || lib.isInt x || x == null;
       in
       checkType val || (val._type or "" == "override" && checkType val.content);
-    merge = loc: defs: lib.mergeOneOption loc (lib.filterOverrides defs);
+    merge = loc: defs: mergeUniqueOption loc (filterOverrides defs);
   };
-
 in
-
 {
-
   options = {
-
     boot.kernel.sysctl = lib.mkOption {
       type =
         let
@@ -56,13 +55,10 @@ in
         parameter may be a string, integer, boolean, or null
         (signifying the option will not appear at all).
       '';
-
     };
-
   };
 
   config = {
-
     environment.etc."sysctl.d/60-nixos.conf".text = lib.concatStrings (
       lib.mapAttrsToList (
         n: v: lib.optionalString (v != null) "${n}=${if v == false then "0" else toString v}\n"

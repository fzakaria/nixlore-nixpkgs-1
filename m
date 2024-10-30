From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/top-level: Enable scope checking
Date: Wed, 30 Oct 2024 13:42:28 +0000
Message-ID: <352374.patch.b74ba3f64858@nixpkgs.nixlore.dev>
In-Reply-To: <352374@nixpkgs.nixlore.dev>
References: <352374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352374/commits/b74ba3f64858308f2858f05c15debe60358d6895
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, mistakes are caught early.
---
 nixos/modules/system/activation/top-level.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 04def9eacdab..00bec5a2c2eb 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -1,8 +1,18 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
+  inherit (lib)
+    concatStringsSep
+    filter
+    literalExpression
+    mkOption
+    mkRemovedOptionModule
+    mkRenamedOptionModule
+    optionalString
+    showWarnings
+    types
+    ;
+
   systemBuilder =
     ''
       mkdir $out

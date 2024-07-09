From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] nixos/awstats: remove with lib;
Date: Tue, 09 Jul 2024 21:02:35 +0000
Message-ID: <325936.patch.ac975b1346f2@nixpkgs.nixlore.dev>
In-Reply-To: <325936@nixpkgs.nixlore.dev>
References: <325936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325936/commits/ac975b1346f2fd0abe82401c39d121a29bf2fa91
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/awstats.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
index a5b0e6347b2b..c91035f95188 100644
--- a/nixos/modules/services/logging/awstats.nix
+++ b/nixos/modules/services/logging/awstats.nix
@@ -1,8 +1,21 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
+  inherit (lib)
+    mkOption
+    types
+    literalExpression
+    mkRemovedOptionModule
+    mkRenamedOptionModule
+    mkEnableOption
+    mkIf
+    optionalString
+    filterAttrs
+    mapAttrs'
+    mapAttrsToList
+    nameValuePair
+    concatStringsSep;
+
   cfg = config.services.awstats;
   package = pkgs.awstats;
   configOpts = {name, config, ...}: {

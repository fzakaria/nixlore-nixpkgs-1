From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ibus: don't check meta.isIbusEngine for ibus.engines elements
Date: Sun, 18 May 2025 21:54:09 +0000
Message-ID: <408518.patch.56fdec8d524e@nixpkgs.nixlore.dev>
In-Reply-To: <408518@nixpkgs.nixlore.dev>
References: <408518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408518/commits/56fdec8d524e10174b186d7db01697e6d59d05e6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existence of meta.isIbusEngine is against our current policy of
white-listing meta attributes,
and there's no significant benefit
to mark these packages with an additional attribute.
---
 nixos/modules/i18n/input-method/ibus.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index f8a9249b042a..cd79d9402547 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -8,11 +8,6 @@ let
   imcfg = config.i18n.inputMethod;
   cfg = imcfg.ibus;
   ibusPackage = pkgs.ibus-with-plugins.override { plugins = cfg.engines; };
-  ibusEngine = lib.types.mkOptionType {
-    name = "ibus-engine";
-    inherit (lib.types.package) descriptionClass merge;
-    check = x: (lib.types.package.check x) && (lib.attrByPath [ "meta" "isIbusEngine" ] false x);
-  };
 
   impanel = lib.optionalString (cfg.panel != null) "--panel=${cfg.panel}";
 
@@ -40,7 +35,7 @@ in
   options = {
     i18n.inputMethod.ibus = {
       engines = lib.mkOption {
-        type = with lib.types; listOf ibusEngine;
+        type = with lib.types; listOf package;
         default = [ ];
         example = lib.literalExpression "with pkgs.ibus-engines; [ mozc hangul ]";
         description =

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Home Assistant Custom Component Errata
Date: Sun, 26 Nov 2023 20:37:26 +0000
Message-ID: <269940.rc1405473420@nixpkgs.nixlore.dev>
In-Reply-To: <269940.rc1405190291@nixpkgs.nixlore.dev>
References: <269940@nixpkgs.nixlore.dev> <269940.rc1405190291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269940#discussion_r1405473420
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -40,12 +40,27 @@ buildHomeAssistantComponent {
> [...]
> +because the owner is `mweinelt` and the domain is `prometheus_sensor`.
> +
> +## Package name
> +
> +The `pname` attribute is a composition of both `owner` and `domain`.
> +
> +Exposing the `domain` attribute separately allows checking for
> +conflicting components at eval time.

```patch
diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 54fd3e17292f..748ec43548ed 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -81,6 +81,15 @@ let
       type = "module";
     }) cfg.customLovelaceModules;
   };
+
+  duplicates = list: let
+    s = naturalSort list;
+  in concatMap (x: if x.fst == x.snd then [x.fst] else []) (lib.zipLists s (tail s));
+
+  customComponentDomains = map (x: x.domain) cfg.customComponents;
+
+  duplicateCustomComponentDomains = duplicates customComponentDomains;
 in {
   imports = [
     # Migrations in NixOS 22.05
@@ -420,6 +429,10 @@ in {
         assertion = cfg.openFirewall -> cfg.config != null;
         message = "openFirewall can only be used with a declarative config";
       }
+      {
+        assertion = duplicateCustomComponentDomains != [];
+        message = "Only one custom component for each domain supported: ${concatMapStringsSep ", " duplicateCustomComponentDomains}";
+      }
     ];
 
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.config.http.server_port ];

From: "Stefan Wiehler" <me@sephalon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/home-assistant: add custom components to used components query
Date: Fri, 25 Apr 2025 13:01:11 +0000
Message-ID: <401747.patch.301574372d6a@nixpkgs.nixlore.dev>
In-Reply-To: <401747@nixpkgs.nixlore.dev>
References: <401747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401747/commits/301574372d6ae4959b3364a40745bd4d665b6037
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be no need to add custom components without YAML configuration to
extraComponents for systemd service modifications to become effective (e.g.
serial access).

(cherry picked from commit 44dd157b6fdd1923e5471e691403ead6d989a608)
---
 nixos/modules/services/home-automation/home-assistant.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index aed1a3ce0439..f94370d3bebf 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -67,7 +67,11 @@ let
     hasAttrByPath (splitString "." component) cfg.config
     || useComponentPlatform component
     || useExplicitComponent component
-    || builtins.elem component (cfg.extraComponents ++ cfg.defaultIntegrations);
+    || builtins.elem component (
+      cfg.extraComponents
+      ++ cfg.defaultIntegrations
+      ++ map (builtins.getAttr "domain") cfg.customComponents
+    );
 
   # Final list of components passed into the package to include required dependencies
   extraComponents = filter useComponent availableComponents;

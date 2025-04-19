From: "Stefan Wiehler" <me@sephalon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/home-assistant: add custom components to used components query
Date: Sat, 19 Apr 2025 15:14:25 +0000
Message-ID: <400094.patch.44dd157b6fdd@nixpkgs.nixlore.dev>
In-Reply-To: <400094@nixpkgs.nixlore.dev>
References: <400094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400094/commits/44dd157b6fdd1923e5471e691403ead6d989a608
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be no need to add custom components without YAML configuration to
extraComponents for systemd service modifications to become effective (e.g.
serial access).
---
 nixos/modules/services/home-automation/home-assistant.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index ad98e75cfbea..2887e5754173 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -20,6 +20,7 @@ let
     filter
     filterAttrsRecursive
     flatten
+    getAttr
     hasAttrByPath
     isAttrs
     isDerivation
@@ -111,7 +112,9 @@ let
     hasAttrByPath (splitString "." component) cfg.config
     || useComponentPlatform component
     || useExplicitComponent component
-    || builtins.elem component (cfg.extraComponents ++ cfg.defaultIntegrations);
+    || builtins.elem component (
+      cfg.extraComponents ++ cfg.defaultIntegrations ++ map (getAttr "domain") cfg.customComponents
+    );
 
   # Final list of components passed into the package to include required dependencies
   extraComponents = filter useComponent availableComponents;

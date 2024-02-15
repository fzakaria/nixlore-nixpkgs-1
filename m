From: "Joshua Manchester" <JManch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewall: add defaultInterfaces option
Date: Thu, 15 Feb 2024 00:56:15 +0000
Message-ID: <288926.patch.cd179a77682b@nixpkgs.nixlore.dev>
In-Reply-To: <288926@nixpkgs.nixlore.dev>
References: <288926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288926/commits/cd179a77682b8bfe6fbbf57ec1bed89994ea9230
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/firewall.nix  | 36 ++++++++++++++++---
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 95308c2a9cfc..d248d5086295 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -302,13 +302,22 @@ in
         '';
       };
 
+      defaultInterfaces = lib.mkOption {
+        type = with lib.types; either (enum [ "all" ]) (listOf str);
+        default = "all";
+        example = [ "eno1" ];
+        description = ''
+          Restricts the {option}`networking.firewall.allowed*` rules to a
+          specific list of network interfaces.
+
+          By default, the rules will apply to all interfaces.
+        '';
+      };
+
       allInterfaces = lib.mkOption {
         internal = true;
         visible = false;
-        default = {
-          default = lib.mapAttrs (name: value: cfg.${name}) commonOptions;
-        }
-        // cfg.interfaces;
+        readOnly = true;
         type = with lib.types; attrsOf (submodule [ { options = commonOptions; } ]);
         description = ''
           All open ports.
@@ -329,8 +338,27 @@ in
           cfg.autoLoadConntrackHelpers -> lib.versionOlder config.boot.kernelPackages.kernel.version "6";
         message = "conntrack helper autoloading has been removed from kernel 6.0 and newer";
       }
+      {
+        assertion = cfg.defaultInterfaces != [ ];
+        message = ''
+          `networking.firewall.defaultInterfaces` cannot be empty.
+          If you want to apply `networking.firewall.allowed*` rules to all interfaces, set it to "all".
+        '';
+      }
     ];
 
+    networking.firewall.allInterfaces =
+      let
+        defaultConfig = lib.mapAttrs (option: _: cfg.${option}) commonOptions;
+      in
+      lib.mkMerge (
+        lib.optional (cfg.defaultInterfaces == "all") { default = defaultConfig; }
+        ++ [ cfg.interfaces ]
+        ++ lib.optional (cfg.defaultInterfaces != "all") (
+          lib.genAttrs cfg.defaultInterfaces (_: defaultConfig)
+        )
+      );
+
     networking.firewall.trustedInterfaces = [ "lo" ];
 
     environment.systemPackages = [ cfg.package ] ++ cfg.extraPackages;

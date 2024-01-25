From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/netmaker: add `services.netmaker.coredns.defaults.bind`
Date: Thu, 25 Jan 2024 13:36:45 +0000
Message-ID: <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768/commits/3a4131d9087ec019a75fe2500e419b1f5ccebaff
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows limiting default CoreDNS listen addresses.
---
 .../services/networking/netmaker/netmaker.nix | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
index 2fcd4debb415..c56a19cae38d 100644
--- a/nixos/modules/services/networking/netmaker/netmaker.nix
+++ b/nixos/modules/services/networking/netmaker/netmaker.nix
@@ -420,22 +420,38 @@ in
       '';
     };
 
+    coredns.defaults.bind = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      apply = value: lib.throwIf (config.services.resolved.enable && value == [ ])
+        "You must either set `services.netmaker.coredns.defaults.bind` to non-empty value or disable `services.resolved`."
+        value;
+      description = lib.mdDoc ''
+        Defines list of IP addresses or interface names that CoreDNS listens on.
+        When empty CoreDNS listens on all ports and addresses possibly interfering with systemd-resolved.
+      '';
+    };
+
     coredns.defaults.config = lib.mkOption {
       type = with lib.types; str;
       default = ''
         .:${builtins.toString config.services.netmaker.coredns.internal.port} {
+          ${lib.optionalString (config.services.netmaker.coredns.defaults.bind != [])
+            "bind ${builtins.concatStringsSep " " config.services.netmaker.coredns.defaults.bind}"}
           import netmaker
           ${lib.optionalString (config.services.netmaker.coredns.defaults.forwards != [])
-              "forward . ${builtins.concatStringsSep " " config.services.netmaker.coredns.defaults.forwards}"}
+            "forward . ${builtins.concatStringsSep " " config.services.netmaker.coredns.defaults.forwards}"}
           ${lib.optionalString config.services.netmaker.coredns.debug "log"}
         }
       '';
       defaultText = lib.literalExpression ''
         '''
           .:''${builtins.toString config.services.netmaker.coredns.internal.port} {
+            ''${lib.optionalString (config.services.netmaker.coredns.defaults.bind != [])
+              "bind ''${builtins.concatStringsSep " " config.services.netmaker.coredns.defaults.bind}"}
             import netmaker
             ''${lib.optionalString (config.services.netmaker.coredns.defaults.forwards != [])
-                "forward . ''${builtins.concatStringsSep " " config.services.netmaker.coredns.defaults.forwards}"}
+              "forward . ''${builtins.concatStringsSep " " config.services.netmaker.coredns.defaults.forwards}"}
             ''${lib.optionalString config.services.netmaker.coredns.debug "log"}
           }
         '''

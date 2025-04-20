From: "Yeshey" <41551785+Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] added assertions for migration instructions
Date: Sun, 20 Apr 2025 19:03:16 +0000
Message-ID: <400372.patch.8621f6ee6125@nixpkgs.nixlore.dev>
In-Reply-To: <400372@nixpkgs.nixlore.dev>
References: <400372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400372/commits/8621f6ee6125e6d3336d6bd777d11e4c0a9b2054
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/games/luanti-server.nix  | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/nixos/modules/services/games/luanti-server.nix b/nixos/modules/services/games/luanti-server.nix
index 077f547dfd58..28d46031d0b6 100644
--- a/nixos/modules/services/games/luanti-server.nix
+++ b/nixos/modules/services/games/luanti-server.nix
@@ -41,7 +41,44 @@ let
     );
 
   flag = val: name: lib.optionals (val != null) ["--${name}" (toString val)];
+
+  oldCfg = config.services.minetest-server;
 in {
+  imports = [
+    (lib.mkRemovedOptionModule ["services" "minetest-server"] ''
+      The Minetest server module has been replaced by the Luanti multi-instance configuration.
+      
+      Instead of:
+        services.minetest-server = { ... };
+      
+      Use:
+        services.luanti-servers.<instanceName> = { ... };
+      
+      See https://<your-docs-url> for migration guide.
+    '')
+  ];
+
+  # Add assertions for specific old options
+  assertions = [
+    {
+      assertion = oldCfg.enable;
+      message = ''
+        The minetest-server service has been replaced by luanti-servers!
+        
+        Update your configuration from:
+          services.minetest-server = { ... };
+        to:
+          services.luanti-servers.<instanceName> = { 
+            enable = true;
+            # Old options map to:
+            port = <old-port>;
+            gameId = <old-gameId>;
+            # ... etc ...
+          };
+      '';
+    }
+  ];
+
   options.services.luanti-servers = lib.mkOption {
     type = lib.types.attrsOf (lib.types.submodule {
       options = {

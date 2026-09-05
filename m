From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/olivetin: fix listen address option casing
Date: Sat, 05 Sep 2026 11:20:29 +0000
Message-ID: <560174.patch.b94f338f1d63@nixpkgs.nixlore.dev>
In-Reply-To: <560174@nixpkgs.nixlore.dev>
References: <560174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560174/commits/b94f338f1d635160c698d1cdccbfb198efaaadb0
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate the camelCase key expected by OliveTin 3k. Keep the old spelling as an alias and exclude it from the generated YAML.

Check the old option with a nondefault port in the existing VM test.

Fixes #553745

Assisted-by: Codex (GPT-6 Astra)
Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 nixos/modules/services/web-apps/olivetin.nix | 14 ++++++++++++--
 nixos/tests/olivetin.nix                     | 14 ++++++++------
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/olivetin.nix b/nixos/modules/services/web-apps/olivetin.nix
index 2709fbb885ba..148db6e2d112 100644
--- a/nixos/modules/services/web-apps/olivetin.nix
+++ b/nixos/modules/services/web-apps/olivetin.nix
@@ -9,6 +9,9 @@ let
   cfg = config.services.olivetin;
 
   settingsFormat = pkgs.formats.yaml { };
+  configFile = settingsFormat.generate "olivetin-config.yaml" (
+    removeAttrs cfg.settings [ "ListenAddressSingleHTTPFrontend" ]
+  );
 in
 
 {
@@ -65,8 +68,15 @@ in
       type = lib.types.submodule {
         freeformType = settingsFormat.type;
 
+        imports = [
+          (lib.mkRenamedOptionModule
+            [ "ListenAddressSingleHTTPFrontend" ]
+            [ "listenAddressSingleHTTPFrontend" ]
+          )
+        ];
+
         options = {
-          ListenAddressSingleHTTPFrontend = lib.mkOption {
+          listenAddressSingleHTTPFrontend = lib.mkOption {
             type = lib.types.str;
             description = ''
               The address to listen on for the internal "microproxy" frontend.
@@ -116,7 +126,7 @@ in
 
         tmp="$(mktemp)"
         ${lib.getExe pkgs.yq-go} eval-all '. as $item ireduce ({}; . *+ $item)' \
-          ${settingsFormat.generate "olivetin-config.yaml" cfg.settings} \
+          ${configFile} \
           $CREDENTIALS_DIRECTORY/config-*.yaml > "$tmp"
         chmod -w "$tmp"
 
diff --git a/nixos/tests/olivetin.nix b/nixos/tests/olivetin.nix
index cb6254ee8fbb..b286567808ad 100644
--- a/nixos/tests/olivetin.nix
+++ b/nixos/tests/olivetin.nix
@@ -8,6 +8,8 @@
     services.olivetin = {
       enable = true;
       settings = {
+        # Keep the old spelling working.
+        ListenAddressSingleHTTPFrontend = "127.0.0.1:8001";
         actions = [
           {
             id = "hello_world";
@@ -28,13 +30,13 @@
   };
 
   interactive.nodes.machine = {
-    services.olivetin.settings.ListenAddressSingleHTTPFrontend = "0.0.0.0:8000";
-    networking.firewall.allowedTCPPorts = [ 8000 ];
+    services.olivetin.settings.listenAddressSingleHTTPFrontend = lib.mkForce "0.0.0.0:8001";
+    networking.firewall.allowedTCPPorts = [ 8001 ];
     virtualisation.forwardPorts = [
       {
         from = "host";
-        host.port = 8000;
-        guest.port = 8000;
+        host.port = 8001;
+        guest.port = 8001;
       }
     ];
   };
@@ -44,11 +46,11 @@
     import shlex
 
     machine.wait_for_unit("olivetin.service")
-    machine.wait_for_open_port(8000)
+    machine.wait_for_open_port(8001)
 
     def start_action(action):
       req = {"actionId": action}
-      cmd = f"curl -H 'Content-Type: application/json' http://localhost:8000/api/olivetin.api.v1.OliveTinApiService/StartActionAndWait -d {shlex.quote(json.dumps(req))}"
+      cmd = f"curl -H 'Content-Type: application/json' http://localhost:8001/api/olivetin.api.v1.OliveTinApiService/StartActionAndWait -d {shlex.quote(json.dumps(req))}"
 
       return json.loads(machine.succeed(cmd))
 

From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/autossh: move sessions from listOf to attrsOf
Date: Thu, 19 Jun 2025 18:36:17 +0000
Message-ID: <418228.patch.cf2f95cd6609@nixpkgs.nixlore.dev>
In-Reply-To: <418228@nixpkgs.nixlore.dev>
References: <418228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418228/commits/cf2f95cd6609291f0980179db13002b6c72fa004
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each item in the list was identified with a name already, so it makes
more sense for them to be this way.
---
 .../manual/release-notes/rl-2511.section.md   |  4 ++
 nixos/modules/services/networking/autossh.nix | 70 ++++++++-----------
 2 files changed, 34 insertions(+), 40 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 9a236172dfe8..4d5aaad35eea 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -48,6 +48,10 @@
 
 - The Pocket ID module ([`services.pocket-id`][#opt-services.pocket-id.enable]) and package (`pocket-id`) has been updated to 1.0.0. Some environment variables have been changed or removed, see the [migration guide](https://pocket-id.org/docs/setup/migrate-to-v1/).
 
+- The AutoSSH module has been updated and requires configuration changes:
+  - `services.autossh.sessions` now uses named attributes instead of a list, removing the need for sessions to have a `name`.
+    - `services.autossh.sessions = [ { name = "some-name"; user = "some-user"; } ];` would be `services.autossh.sessions.some-name = { user = "some-user"; };`.
+
 - The `yeahwm` package and `services.xserver.windowManager.yeahwm` module were removed due to the package being broken and unmaintained upstream.
 
 - The `services.siproxd` module has been removed as `siproxd` is unmaintained and broken with libosip 5.x.
diff --git a/nixos/modules/services/networking/autossh.nix b/nixos/modules/services/networking/autossh.nix
index 683134f0b023..7aaf26f2f089 100644
--- a/nixos/modules/services/networking/autossh.nix
+++ b/nixos/modules/services/networking/autossh.nix
@@ -19,14 +19,9 @@ in
     services.autossh = {
 
       sessions = lib.mkOption {
-        type = lib.types.listOf (
+        type = lib.types.attrsOf (
           lib.types.submodule {
             options = {
-              name = lib.mkOption {
-                type = lib.types.str;
-                example = "socks-peer";
-                description = "Name of the local AutoSSH session";
-              };
               user = lib.mkOption {
                 type = lib.types.str;
                 example = "bill";
@@ -57,20 +52,19 @@ in
           }
         );
 
-        default = [ ];
+        default = { };
         description = ''
           List of AutoSSH sessions to start as systemd services. Each service is
-          named 'autossh-{session.name}'.
+          named 'autossh-{name}'.
         '';
 
-        example = [
-          {
-            name = "socks-peer";
+        example = {
+          socks-peer = {
             user = "bill";
             monitoringPort = 20000;
             extraArguments = "-N -D4343 billremote@socks.host.net";
-          }
-        ];
+          };
+        };
 
       };
     };
@@ -83,33 +77,29 @@ in
 
     systemd.services =
 
-      lib.foldr (
-        s: acc:
-        acc
-        // {
-          "autossh-${s.name}" =
-            {
-              description = "AutoSSH session (" + s.name + ")";
-
-              after = [ "network.target" ];
-              wantedBy = [ "multi-user.target" ];
-
-              # To be able to start the service with no network connection
-              environment.AUTOSSH_GATETIME = "0";
-
-              # How often AutoSSH checks the network, in seconds
-              environment.AUTOSSH_POLL = "30";
-
-              serviceConfig = {
-                User = "${s.user}";
-                # AutoSSH may exit with 0 code if the SSH session was
-                # gracefully terminated by either local or remote side.
-                Restart = "on-success";
-                ExecStart = "${pkgs.autossh}/bin/autossh -M ${toString s.monitoringPort} ${s.extraArguments}";
-              };
-            };
-        }
-      ) { } cfg.sessions;
+      lib.attrsets.mapAttrs' (
+        name: value:
+        lib.attrsets.nameValuePair ("autossh-${name}") ({
+          description = "AutoSSH session (" + name + ")";
+
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+
+          # To be able to start the service with no network connection
+          environment.AUTOSSH_GATETIME = "0";
+
+          # How often AutoSSH checks the network, in seconds
+          environment.AUTOSSH_POLL = "30";
+
+          serviceConfig = {
+            User = "${value.user}";
+            # AutoSSH may exit with 0 code if the SSH session was
+            # gracefully terminated by either local or remote side.
+            Restart = "on-success";
+            ExecStart = "${pkgs.autossh}/bin/autossh -M ${toString value.monitoringPort} ${value.extraArguments}";
+          };
+        })
+      ) cfg.sessions;
 
     environment.systemPackages = [ pkgs.autossh ];
 

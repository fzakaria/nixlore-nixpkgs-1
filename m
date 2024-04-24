From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/forgejo: Cleanup SSH settings
Date: Wed, 24 Apr 2024 05:48:55 +0000
Message-ID: <306457.patch.87c67e62f22b@nixpkgs.nixlore.dev>
In-Reply-To: <306457@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457/commits/87c67e62f22b33ffcc85f6f561f9576f2d64a3e5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the necessary capabilities to bind to the port if SSH_PORT is lower
than 1024, and also resolves issue #306205 by fixing the mentioned check
as well as documenting the mentioned option.
---
 nixos/modules/services/misc/forgejo.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index a0e0827d38b2..5f5eb5bec986 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -325,6 +325,18 @@ in
                 description = "Disable external SSH feature.";
               };
 
+              START_SSH_SERVER = (mkEnableOption "START_SSH_SERVER" //{
+                description = ''
+                  When enabled, use Forgejo's built-in SSH server instead of the
+                  hosts' existing SSH server ({option}`services.openssh.enable`).
+                  ::: {.note}
+                  This likely requires manually changing the value of either
+                  {option}`services.openssh.ports` or
+                  {option}`services.forgejo.settings.server.SSH_LISTEN_PORT` so they don't collide.
+                  :::
+                '';
+              });
+
               SSH_PORT = mkOption {
                 type = types.port;
                 default = 22;
@@ -655,6 +667,10 @@ in
         SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid" "setrlimit" ];
         # cfg.secrets
         LoadCredential = map (e: "${e.env}:${e.path}") secrets;
+      } // lib.optionalAttrs (cfg.settings.server.SSH_PORT < 1024) {
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
+        PrivateUsers = false;
       };
 
       environment = {
@@ -665,7 +681,7 @@ in
       };
     };
 
-    services.openssh.settings.AcceptEnv = mkIf (!cfg.settings.START_SSH_SERVER or false) "GIT_PROTOCOL";
+    services.openssh.settings.AcceptEnv = mkIf (!cfg.settings.server.START_SSH_SERVER or false) "GIT_PROTOCOL";
 
     users.users = mkIf (cfg.user == "forgejo") {
       forgejo = {

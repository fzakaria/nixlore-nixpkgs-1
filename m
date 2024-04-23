From: "Colin Campbell" <colinc899@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/traefik: add environment option
Date: Tue, 23 Apr 2024 00:53:01 +0000
Message-ID: <306143.patch.07bd1dc94e06@nixpkgs.nixlore.dev>
In-Reply-To: <306143@nixpkgs.nixlore.dev>
References: <306143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306143/commits/07bd1dc94e065fb95a740d5d2306e44ffe7d9968
X-GitHub-Login: colinjc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/traefik.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 9c53455bcf3d..db17056d45ea 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -137,6 +137,15 @@ in {
         will be substituted into the static configuration file using envsubst.
       '';
     };
+
+    environment = mkOption {
+      default = {};
+      type = types.attrsOf types.str;
+      example = { CLOUDFLARE_EMAIL_FILE = "/run/secrets/cloudflare-email"; };
+      description = ''
+        Extra environment variables passed to traefik.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -149,6 +158,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       startLimitIntervalSec = 86400;
       startLimitBurst = 5;
+      environment = {} // cfg.environment;
       serviceConfig = {
         EnvironmentFile = cfg.environmentFiles;
         ExecStartPre = lib.optional (cfg.environmentFiles != [])

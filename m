From: "cy" <hi@cything.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/caddy: add environmentFile option
Date: Mon, 09 Dec 2024 19:23:29 +0000
Message-ID: <363694.patch.d122f4080f11@nixpkgs.nixlore.dev>
In-Reply-To: <363694@nixpkgs.nixlore.dev>
References: <363694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363694/commits/d122f4080f11a241f95886ae3d52ee2156c3e98b
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/caddy/default.nix    | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 8f8a4da35cc5..9261fe340b13 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -321,6 +321,41 @@ in
         :::
       '';
     };
+
+    environmentFile = mkOption {
+      type = with types; nullOr path;
+      default = null;
+      example = "/run/secrets/caddy.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)`.
+
+        You can use environment variables to pass secrets to the service without adding
+        them to the world-redable nix store.
+
+        ```
+        # in configuration.nix
+        services.caddy.environmentFile = "/run/secrets/caddy.env";
+        services.caddy.globalConfig = '''
+          {
+            acme_ca https://acme.zerossl.com/v2/DV90
+            acme_eab {
+              key_id {$EAB_KEY_ID}
+              mac_key {$EAB_MAC_KEY}
+            }
+          }
+        ''';
+        ```
+
+        ```
+        # in /run/secrets/caddy.env
+        EAB_KEY_ID=secret
+        EAB_MAC_KEY=secret
+        ```
+
+        Find more examples
+        [here](https://caddyserver.com/docs/caddyfile/concepts#environment-variables)
+      '';
+    };
   };
 
   # implementation
@@ -378,6 +413,7 @@ in
         Restart = "on-failure";
         RestartPreventExitStatus = 1;
         RestartSec = "5s";
+        EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
 
         # TODO: attempt to upstream these options
         NoNewPrivileges = true;

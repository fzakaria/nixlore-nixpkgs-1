From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/headplane: nix fmt
Date: Sun, 23 Aug 2026 22:29:49 +0000
Message-ID: <555876.patch.25893428d8d3@nixpkgs.nixlore.dev>
In-Reply-To: <555876@nixpkgs.nixlore.dev>
References: <555876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555876/commits/25893428d8d3ab56ae5d7eaab0b086989b738be7
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/headplane.nix | 52 +++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
index f69d3b4a1902..fa259b1aef70 100644
--- a/nixos/modules/services/networking/headplane.nix
+++ b/nixos/modules/services/networking/headplane.nix
@@ -351,7 +351,7 @@ in
               description = ''
                 Explicitly control OIDC availability.
                 Set to false to define OIDC config without enabling it.
-                    '';
+              '';
             };
 
             issuer = mkOption {
@@ -489,16 +489,13 @@ in
         '';
       }
       {
-        assertion =
-          !agentSettings.enabled || cfg.settings.headscale.api_key_path != null;
+        assertion = !agentSettings.enabled || cfg.settings.headscale.api_key_path != null;
         message = ''
           services.headplane.settings.headscale.api_key_path must be set when the agent is enabled.
         '';
       }
       {
-        assertion =
-          !cfg.settings.server.proxy_auth.enabled
-          || cfg.settings.headscale.api_key_path != null;
+        assertion = !cfg.settings.server.proxy_auth.enabled || cfg.settings.headscale.api_key_path != null;
         message = ''
           services.headplane.settings.headscale.api_key_path must be set
           when services.headplane.settings.server.proxy_auth.enabled is true.
@@ -508,26 +505,29 @@ in
       }
     ];
 
-    warnings = lib.optional (
-      !cfg.settings.oidc.enabled
-      && lib.any (p: p cfg.settings.oidc) [
-        # `issuer` and `client_id` have no default and error when unset, so
-        # guard the read; success means the user set them.
-        (o: (builtins.tryEval o.issuer).success)
-        (o: (builtins.tryEval o.client_id).success)
-        # The remaining predefined leaves default to `null` and are always
-        # readable; a non-null value means the user set them.
-        (o: o.client_secret_path != null)
-        (o: o.authorization_endpoint != null)
-        (o: o.token_endpoint != null)
-        (o: o.userinfo_endpoint != null)
-      ]
-    ) ''
-      services.headplane.settings.oidc.enable is now `false` by default. You have
-      set OIDC-related options under services.headplane.settings.oidc, but OIDC
-      will stay disabled until you explicitly set
-      `services.headplane.settings.oidc.enable = true`.
-    '';
+    warnings =
+      lib.optional
+        (
+          !cfg.settings.oidc.enabled
+          && lib.any (p: p cfg.settings.oidc) [
+            # `issuer` and `client_id` have no default and error when unset, so
+            # guard the read; success means the user set them.
+            (o: (builtins.tryEval o.issuer).success)
+            (o: (builtins.tryEval o.client_id).success)
+            # The remaining predefined leaves default to `null` and are always
+            # readable; a non-null value means the user set them.
+            (o: o.client_secret_path != null)
+            (o: o.authorization_endpoint != null)
+            (o: o.token_endpoint != null)
+            (o: o.userinfo_endpoint != null)
+          ]
+        )
+        ''
+          services.headplane.settings.oidc.enable is now `false` by default. You have
+          set OIDC-related options under services.headplane.settings.oidc, but OIDC
+          will stay disabled until you explicitly set
+          `services.headplane.settings.oidc.enable = true`.
+        '';
 
     environment = {
       systemPackages = [ cfg.package ];

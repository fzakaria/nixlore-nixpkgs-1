From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/opencloud: slightly better documentation
Date: Wed, 21 May 2025 18:55:53 +0000
Message-ID: <409515.patch.448ae8f0bc78@nixpkgs.nixlore.dev>
In-Reply-To: <409515@nixpkgs.nixlore.dev>
References: <409515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409515/commits/448ae8f0bc783a1230ee0f87d01a3a86d7614e10
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/opencloud.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
index 0eded3cc96f9..90820822d64e 100644
--- a/nixos/modules/services/web-apps/opencloud.nix
+++ b/nixos/modules/services/web-apps/opencloud.nix
@@ -80,6 +80,18 @@ in
           The possible config options are currently not well documented, see source code:
           https://github.com/opencloud-eu/opencloud/blob/main/pkg/config/config.go
         '';
+
+        example = {
+          proxy = {
+            auto_provision_accounts = true;
+            oidc.rewrite_well_known = true;
+            role_assignment = {
+              driver = "oidc";
+              oidc_role_mapper.role_claim = "opencloud_roles";
+            };
+          };
+          web.web.config.oidc.scope = "openid profile email opencloud_roles";
+        };
       };
 
       environmentFile = lib.mkOption {
@@ -105,6 +117,8 @@ in
 
           Use this to set configuration that may affect multiple microservices.
 
+          Set `OC_INSECURE = "false"` if you want OpenCloud to terminate TLS.
+
           Configuration provided here will override `settings`.
         '';
         example = {

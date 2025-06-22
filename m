From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prefect: add user to service Prefect doesn't play so well with a dynamic user. It has assets that need to change ownership on every update. I suppose you could make it work with dynamic user, but the simplest is to have a user running the service.
Date: Sun, 22 Jun 2025 10:44:16 +0000
Message-ID: <418961.patch.cfa0128f492e@nixpkgs.nixlore.dev>
In-Reply-To: <418961@nixpkgs.nixlore.dev>
References: <418961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418961/commits/cfa0128f492eaf3f63c36df3b3f9ae639cc95bd8
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/prefect.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/services/scheduling/prefect.nix b/nixos/modules/services/scheduling/prefect.nix
index 409279edd692..2b012ebb059e 100644
--- a/nixos/modules/services/scheduling/prefect.nix
+++ b/nixos/modules/services/scheduling/prefect.nix
@@ -18,6 +18,10 @@ let
     port
     ;
 
+  # Dynamic user doesn't play well with prefect
+  # It has assets that needs to change ownership
+  # On every version update.
+  defaultUser = "prefect";
 in
 {
   options.services.prefect = {
@@ -94,6 +98,12 @@ in
       '';
     };
 
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = defaultUser;
+      description = "User under which Paperless runs.";
+    };
+
     # now define workerPools as an attribute set of submodules,
     # each key is the pool name, and the submodule has an installPolicy
     workerPools = lib.mkOption {
@@ -136,6 +146,18 @@ in
           wantedBy = [ "multi-user.target" ];
           after = [ "network.target" ];
 
+          users = lib.optionalAttrs (cfg.user == defaultUser) {
+            users.${defaultUser} = {
+              group = defaultUser;
+              uid = config.ids.uids.prefect;
+              home = cfg.dataDir;
+            };
+
+            groups.${defaultUser} = {
+              gid = config.ids.gids.prefect;
+            };
+          };
+
           serviceConfig = {
             DynamicUser = true;
             StateDirectory = "prefect-server";

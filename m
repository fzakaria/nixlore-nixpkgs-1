From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: make db_path option writeable
Date: Sat, 17 May 2025 00:03:54 +0000
Message-ID: <407768.patch.a24afda6e0ca@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768/commits/a24afda6e0cac19c20f6bd25af0e1777173518a8
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 002144888ecf..fa12638ad394 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -75,6 +75,8 @@ let
     filteredPaths ++ filteredNew
   ) [ ];
 
+  parentFolderOf = filePath: lib.concatStringsSep "/" (lib.dropEnd 1 (splitString "/" filePath));
+
   defaultServiceConfig = {
     # Setting the type to notify enables additional healthchecks, ensuring units
     # after and requiring kanidm-* wait for it to complete startup
@@ -281,7 +283,6 @@ in
           db_path = mkOption {
             description = "Path to Kanidm database.";
             default = "/var/lib/kanidm/kanidm.db";
-            readOnly = true;
             type = types.path;
           };
           tls_chain = mkOption {
@@ -895,7 +896,10 @@ in
             ]
             ++ optional (
               cfg.enablePam && cfg.unixSettings ? home_mount_prefix
-            ) cfg.unixSettings.home_mount_prefix;
+            ) cfg.unixSettings.home_mount_prefix
+            ++ optional (
+              cfg.serverSettings.db_path != "/var/lib/kanidm"
+            ) parentFolderOf cfg.serverSettings.db_path;
 
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
           CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];

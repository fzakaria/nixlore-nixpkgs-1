From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/geth: use LoadCredential for JWT secret
Date: Fri, 31 Jan 2025 11:17:12 +0000
Message-ID: <378254.patch.a33d936d0703@nixpkgs.nixlore.dev>
In-Reply-To: <378254@nixpkgs.nixlore.dev>
References: <378254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378254/commits/a33d936d07030da02ec0e4d43ce1e6987fc2c324
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/blockchain/ethereum/geth.nix | 5 ++++-
 nixos/tests/geth.nix                                | 8 ++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
index 0c406c595a74..494be9438480 100644
--- a/nixos/modules/services/blockchain/ethereum/geth.nix
+++ b/nixos/modules/services/blockchain/ethereum/geth.nix
@@ -212,6 +212,9 @@ in
             DynamicUser = true;
             Restart = "always";
             StateDirectory = stateDir;
+            LoadCredential = lib.optionalString (
+              cfg.authrpc.jwtsecret != ""
+            ) "jwtsecret:${cfg.authrpc.jwtsecret}";
 
             # Hardening measures
             PrivateTmp = "true";
@@ -244,7 +247,7 @@ in
               --authrpc.addr ${cfg.authrpc.address} --authrpc.port ${toString cfg.authrpc.port} --authrpc.vhosts ${lib.concatStringsSep "," cfg.authrpc.vhosts} \
               ${
                 if (cfg.authrpc.jwtsecret != "") then
-                  ''--authrpc.jwtsecret ${cfg.authrpc.jwtsecret}''
+                  ''--authrpc.jwtsecret "$CREDENTIALS_DIRECTORY"/jwtsecret''
                 else
                   ''--authrpc.jwtsecret ${dataDir}/geth/jwtsecret''
               } \
diff --git a/nixos/tests/geth.nix b/nixos/tests/geth.nix
index 984b46935b86..e326c337f8c4 100644
--- a/nixos/tests/geth.nix
+++ b/nixos/tests/geth.nix
@@ -26,8 +26,16 @@ import ./make-test-python.nix (
           authrpc = {
             enable = true;
             port = 18551;
+            jwtsecret = "/etc/geth/jwt";
           };
         };
+        environment.etc."geth/jwt" = {
+          # Make this unreadable by the service's dynamic user, to ensure it's loaded via LoadCredential.
+          mode = "0400";
+          user = "root";
+          # openssl rand -hex 32 | tr -d "\n"
+          text = "39327aa201f12b31c9f955328025a69abfa6e8ab6e74b13d95dae6a98f963332";
+        };
       };
 
     testScript = ''

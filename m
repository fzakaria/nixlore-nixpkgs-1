From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fix: simplify tmpfiles config
Date: Mon, 03 Mar 2025 23:53:58 +0000
Message-ID: <386878.patch.184df153cc40@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878/commits/184df153cc405d00858e774a5e064566ef414a80
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/openbao.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
index caa077009ef2..0e8769bf3b9f 100644
--- a/nixos/modules/services/security/openbao.nix
+++ b/nixos/modules/services/security/openbao.nix
@@ -216,9 +216,16 @@ in
     };
     users.groups.openbao = { };
 
-    systemd.tmpfiles.rules = lib.optional (
-      cfg.storagePath != null
-    ) "d '${cfg.storagePath}' 0700 openbao openbao - -";
+    systemd.tmpfiles.settings = lib.mkIf (cfg.storagePath != null) {
+      openbao = {
+        ${cfg.storagePath} = {
+          d = {
+            mode = "0700";
+            group = "openbao";
+          };
+        };
+      };
+    };
 
     systemd.services.openbao = {
       description = "OpenBao server daemon";

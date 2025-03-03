From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fix: add assertion to ensure dev is set if devRootTokenID is set
Date: Mon, 03 Mar 2025 23:54:00 +0000
Message-ID: <386878.patch.16d63a4c1a23@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878/commits/16d63a4c1a235aac15baae559cbf915c9930088f
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/openbao.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
index af339f1d8628..ce012ade6f42 100644
--- a/nixos/modules/services/security/openbao.nix
+++ b/nixos/modules/services/security/openbao.nix
@@ -71,7 +71,7 @@ in
         type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
-          Initial root token. This only applies when {option}`services.openbao.dev` is true
+          Initial root token. This requires {option}`services.openbao.dev` to be set to true
         '';
       };
 
@@ -206,6 +206,10 @@ in
         );
         message = ''You must set services.openbao.storagePath only when using the "file" or "raft" backend'';
       }
+      {
+        assertion = cfg.dev || cfg.devRootTokenID == null;
+        message = "If devRootTokenID is set then dev must also be set";
+      }
     ];
 
     users.users.openbao = {

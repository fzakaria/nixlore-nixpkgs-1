From: "Lynn" <code@lynn.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vault: change type and default of devRootTokenID Previously you needed to set an devRootTokenID when dev=true despite the option being optional Caused by wrong default value and not allowing null as value
Date: Wed, 01 May 2024 14:35:58 +0000
Message-ID: <308300.patch.e654c8fd6758@nixpkgs.nixlore.dev>
In-Reply-To: <308300@nixpkgs.nixlore.dev>
References: <308300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308300/commits/e654c8fd67583a1cfdc9b2f69493776781009d57
X-GitHub-Login: Lynnaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/vault.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
index ab86da47b2e1..650f9bda99c3 100644
--- a/nixos/modules/services/security/vault.nix
+++ b/nixos/modules/services/security/vault.nix
@@ -56,8 +56,8 @@ in
       };
 
       devRootTokenID = mkOption {
-        type = types.str;
-        default = false;
+        type = types.nullOr types.str;
+        default = null;
         description = ''
           Initial root token. This only applies when {option}`services.vault.dev` is true
         '';

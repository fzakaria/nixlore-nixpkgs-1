From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/postgresql: mitigate adding the passwordFile to the Nix store
Date: Thu, 11 Jul 2024 12:52:02 +0000
Message-ID: <326306.patch.3757773806e1@nixpkgs.nixlore.dev>
In-Reply-To: <326306@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306/commits/3757773806e1535766dfd719b6df754775192c7c
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it and this prevents trivial cases of adding the referenced file to the
Nix store.
---
 nixos/modules/services/databases/postgresql.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index a383a757bcf6..5efc21e3bf1e 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -191,6 +191,7 @@ in
 
             passwordFile = mkOption {
               type = with lib.types; nullOr path;
+              apply = toString;
               example = "/run/keys/db_user_pw";
               default = null;
               description = ''

From: "Linden Krouse" <linden@krouse.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Forgejo: Changed default database creation strategy to false
Date: Tue, 03 Jun 2025 06:35:09 +0000
Message-ID: <413498.patch.329b562390dc@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498/commits/329b562390dc9d56f56591b54a15e0a7f3476618
X-GitHub-Login: Lindenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current default is to enable the postgres module and create a user and database for forgejo. This can cause breaking changes to the host's system if another database management system is used (such as Patroni) and is unnecessary when a remote host is defined.
---
 nixos/modules/services/misc/forgejo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 7da42084550d..b65ccb1767f7 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -236,7 +236,7 @@ in
 
         createDatabase = mkOption {
           type = types.bool;
-          default = true;
+          default = !(lib.versionAtLeast config.system.stateVersion "25.11");
           description = "Whether to create a local database automatically.";
         };
       };

From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/postgresql: Simplify meta.tests
Date: Wed, 04 Jun 2025 12:55:54 +0000
Message-ID: <413892.patch.1c7117ceca89@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/1c7117ceca8911245270d1302c72cdd099da1624
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
 nixos/modules/services/databases/postgresql.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 118676cf131f..50391f3f4d77 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -944,9 +944,5 @@ in
 
   meta.doc = ./postgresql.md;
   meta.maintainers = pkgs.postgresql.meta.maintainers;
-  meta.tests =
-    { nixosTests }:
-    {
-      inherit (nixosTests) postgresql;
-    };
+  meta.tests = { nixosTests }: nixosTests.postgresql;
 }

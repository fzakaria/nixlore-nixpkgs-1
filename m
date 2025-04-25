From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.Rmpi: fix build
Date: Fri, 25 Apr 2025 09:35:08 +0000
Message-ID: <401688.patch.ee17ad66273c@nixpkgs.nixlore.dev>
In-Reply-To: <401688@nixpkgs.nixlore.dev>
References: <401688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401688/commits/ee17ad66273cffd6d00229ca8c8b1e6aec150cb9
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs prted
---
 pkgs/development/r-modules/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 57f222fa658d..555de2ab0b5d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -716,7 +716,10 @@ let
       gmp
       mpfr.dev
     ];
-    Rmpi = [ pkgs.mpi ];
+    Rmpi = with pkgs; [
+      mpi.dev
+      prrte.dev
+    ];
     RMySQL = with pkgs; [
       zlib
       libmysqlclient

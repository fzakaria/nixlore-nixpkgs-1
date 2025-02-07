From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84Extensions.mysqlnd: enable `--with-mysqlnd-ssl` flag
Date: Fri, 07 Feb 2025 16:32:13 +0000
Message-ID: <380132.patch.298e6c473edb@nixpkgs.nixlore.dev>
In-Reply-To: <380132@nixpkgs.nixlore.dev>
References: <380132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380132/commits/298e6c473edb37adcd50b7e9295ac9dbe94d0e1e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index b6657c020ee8..978c42a0d305 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -43,7 +43,6 @@
   uwimap,
   valgrind,
   zlib,
-  fetchpatch,
 }:
 
 lib.makeScope pkgs.newScope (
@@ -544,6 +543,7 @@ lib.makeScope pkgs.newScope (
                   zlib
                   openssl
                 ];
+                configureFlags = [ "--with-mysqlnd-ssl" ];
                 # The configure script doesn't correctly add library link
                 # flags, so we add them to the variable used by the Makefile
                 # when linking.

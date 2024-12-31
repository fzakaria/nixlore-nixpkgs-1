From: "Mel Bourgeois" <mason.bourgeois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-bjnp: ignore unused variable
Date: Tue, 31 Dec 2024 03:15:29 +0000
Message-ID: <369561.patch.8e3dc64d2efb@nixpkgs.nixlore.dev>
In-Reply-To: <369561@nixpkgs.nixlore.dev>
References: <369561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369561/commits/8e3dc64d2efbf22d6f5fe8bb10eda04c5efcf464
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this compiler flag, the build fails with:

> bjnp-utils.c: In function 'get_address_info':
> bjnp-utils.c:90:8: error: unused variable 'tmp_addr'
>    90 |   char tmp_addr[BJNP_HOST_MAX];
>       |        ^~~~~~~~
---
 pkgs/by-name/cu/cups-bjnp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups-bjnp/package.nix b/pkgs/by-name/cu/cups-bjnp/package.nix
index bf842bead912..8702daa4884a 100644
--- a/pkgs/by-name/cu/cups-bjnp/package.nix
+++ b/pkgs/by-name/cu/cups-bjnp/package.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
     "-include stdio.h"
     "-Wno-error=stringop-truncation"
     "-Wno-error=deprecated-declarations"
+    "-Wno-unused-variable"
   ];
 
   meta = {

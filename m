From: "agj" <agj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php84Extensions.decimal: better adhere to Nixpkgs standards
Date: Sat, 01 Feb 2025 15:49:04 +0000
Message-ID: <378564.patch.36131981408c@nixpkgs.nixlore.dev>
In-Reply-To: <378564@nixpkgs.nixlore.dev>
References: <378564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378564/commits/36131981408c94edfb5c5ad17b752bed3ac38c6b
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/php-packages/decimal/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/decimal/default.nix b/pkgs/development/php-packages/decimal/default.nix
index 806eb8f0e2d9..ad63e5ad6a9a 100644
--- a/pkgs/development/php-packages/decimal/default.nix
+++ b/pkgs/development/php-packages/decimal/default.nix
@@ -11,9 +11,8 @@ buildPecl {
   pname = "decimal";
 
   version = version;
-  sha256 = "it8w8hOLYwtCZoDYhaP5k5TD/pQLtj37K2lSESF80ok=";
+  hash = "sha256-it8w8hOLYwtCZoDYhaP5k5TD/pQLtj37K2lSESF80ok=";
 
-  internalDeps = lib.optional (lib.versionOlder php.version "8.0") php.extensions.json;
   buildInputs = [ mpdecimal ];
   configureFlags = [ "--with-libmpdec-path=${mpdecimal}" ];
 
@@ -22,7 +21,6 @@ buildPecl {
     homepage = "https://php-decimal.github.io";
     changelog = "https://pecl.php.net/package-changelog.php?package=decimal&release=${version}";
     license = lib.licenses.mit;
-    broken = lib.versionOlder php.version "7.0";
     maintainers = lib.teams.php.members;
   };
 }

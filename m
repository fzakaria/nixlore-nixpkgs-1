From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php8{1-3}Extensions.phalcon: fix compilation with gcc 14
Date: Wed, 22 Jan 2025 16:36:54 +0000
Message-ID: <375869.patch.5d0b417dcb20@nixpkgs.nixlore.dev>
In-Reply-To: <375869@nixpkgs.nixlore.dev>
References: <375869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375869/commits/5d0b417dcb20a24e1584a9e34d2f6e411d326e2a
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phalcon/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
index e571c746f652..2bf046eb88dc 100644
--- a/pkgs/development/php-packages/phalcon/default.nix
+++ b/pkgs/development/php-packages/phalcon/default.nix
@@ -23,6 +23,10 @@ buildPecl rec {
     php.extensions.pdo
   ];
 
+  # Fix GCC 14 build.
+  # from incompatible pointer type [-Wincompatible-pointer-types]
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ pcre2 ];
 

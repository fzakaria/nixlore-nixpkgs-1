From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ldmud: use libxcrypt-legacy
Date: Sat, 30 Nov 2024 00:12:18 +0000
Message-ID: <360262.patch.5612ed0305cd@nixpkgs.nixlore.dev>
In-Reply-To: <360262@nixpkgs.nixlore.dev>
References: <360262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360262/commits/5612ed0305cdb3a7d1c51557e010520441fe5ee0
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LDMud game driver defaults to using a legacy DES hash that is
(sensibly) only enabled in the libxcrypt-legacy derivation, not
libxcrypt.

This commit switches LDMud to that build input instead of libxcrypt.
This fixes a runtime error when calling `efun::crypt()` from LPC that
would print a confusing error message like "crypt() is not available.".
---
 pkgs/games/ldmud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
index 8287b3274c7d..7d6092752066 100644
--- a/pkgs/games/ldmud/default.nix
+++ b/pkgs/games/ldmud/default.nix
@@ -7,7 +7,7 @@
 , libiconv
 , pcre
 , libgcrypt
-, libxcrypt
+, libxcrypt-legacy
 , json_c
 , libxml2
 , ipv6Support ? false
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs =
     [ autoreconfHook pkg-config bison ];
-  buildInputs = [ libgcrypt libxcrypt pcre json_c libxml2 ]
+  buildInputs = [ libgcrypt libxcrypt-legacy pcre json_c libxml2 ]
     ++ lib.optional mccpSupport zlib ++ lib.optional mysqlSupport libmysqlclient
     ++ lib.optional postgresSupport libpq
     ++ lib.optional sqliteSupport sqlite ++ lib.optional tlsSupport openssl

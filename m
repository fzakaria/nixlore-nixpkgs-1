From: "Torgeir Strand Henriksen" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdkafka: Add curl dependency for OAuth support.
Date: Wed, 16 Oct 2024 09:28:26 +0000
Message-ID: <348993.patch.ddaa1751faca@nixpkgs.nixlore.dev>
In-Reply-To: <348993@nixpkgs.nixlore.dev>
References: <348993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348993/commits/ddaa1751faca609b8818701628e4d81dea06bbb5
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rdkafka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/rdkafka/default.nix b/pkgs/development/libraries/rdkafka/default.nix
index a748f3a86c57..0f9cf4466261 100644
--- a/pkgs/development/libraries/rdkafka/default.nix
+++ b/pkgs/development/libraries/rdkafka/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, zlib, zstd, pkg-config, python3, openssl, which }:
+{ lib, stdenv, fetchFromGitHub, zlib, zstd, pkg-config, python3, openssl, which, curl }:
 
 stdenv.mkDerivation rec {
   pname = "rdkafka";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config python3 which ];
 
-  buildInputs = [ zlib zstd openssl ];
+  buildInputs = [ zlib zstd openssl curl ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=strict-overflow";
 

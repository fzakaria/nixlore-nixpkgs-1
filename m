From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monero-cli, monero-gui: pin boost 1.86
Date: Sun, 19 Jan 2025 22:56:42 +0000
Message-ID: <375181.patch.c1e831fbb117@nixpkgs.nixlore.dev>
In-Reply-To: <375181@nixpkgs.nixlore.dev>
References: <375181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375181/commits/c1e831fbb117cfa736f8387db2b44af9808b9c1b
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/monero-cli/default.nix | 4 ++--
 pkgs/applications/blockchains/monero-gui/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
index bf0582183356..0b4f90b2313f 100644
--- a/pkgs/applications/blockchains/monero-cli/default.nix
+++ b/pkgs/applications/blockchains/monero-cli/default.nix
@@ -5,7 +5,7 @@
   fetchpatch2,
   cmake,
   pkg-config,
-  boost,
+  boost186,
   libsodium,
   miniupnpc,
   openssl,
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
-      boost
+      boost186 # uses boost/asio/io_service.hpp
       libsodium
       miniupnpc
       openssl
diff --git a/pkgs/applications/blockchains/monero-gui/default.nix b/pkgs/applications/blockchains/monero-gui/default.nix
index f1173d97f8d9..57c949f451f3 100644
--- a/pkgs/applications/blockchains/monero-gui/default.nix
+++ b/pkgs/applications/blockchains/monero-gui/default.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   makeDesktopItem,
-  boost,
+  boost186,
   cmake,
   libgcrypt,
   libgpg-error,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
-      boost
+      boost186 # uses boost/asio/io_service.hpp
       libgcrypt
       libgpg-error
       libsodium

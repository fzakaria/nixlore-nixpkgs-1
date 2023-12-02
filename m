From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] spdk: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:08 +0000
Message-ID: <271568.patch.da70691a3630@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/da70691a3630aaaae6435928cd22bd3398113196
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to compile, this required adding `zstd` as well.

See nixos/nixpkgs#271473
---
 pkgs/development/libraries/spdk/default.nix | 28 +++++++++++----------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/spdk/default.nix b/pkgs/development/libraries/spdk/default.nix
index c62f54b14091..38fe9239df9c 100644
--- a/pkgs/development/libraries/spdk/default.nix
+++ b/pkgs/development/libraries/spdk/default.nix
@@ -1,26 +1,27 @@
-{ lib, stdenv
+{ lib
+, stdenv
+, ensureNewerSourcesForZipFilesHook
 , fetchFromGitHub
-, ncurses
-, python3
 , cunit
 , dpdk
+, elfutils
+, jansson
 , libaio
 , libbsd
+, libnl
+, libpcap
 , libuuid
+, ncurses
 , numactl
 , openssl
 , pkg-config
+, python3
 , zlib
-, libpcap
-, libnl
-, libelf
-, jansson
-, ensureNewerSourcesForZipFilesHook
+, zstd
 }:
 
 stdenv.mkDerivation rec {
   pname = "spdk";
-
   version = "23.09";
 
   src = fetchFromGitHub {
@@ -41,17 +42,18 @@ stdenv.mkDerivation rec {
   buildInputs = [
     cunit
     dpdk
+    elfutils
     jansson
     libaio
     libbsd
-    libelf
-    libuuid
-    libpcap
     libnl
+    libpcap
+    libuuid
+    ncurses
     numactl
     openssl
-    ncurses
     zlib
+    zstd
   ];
 
   patches = [

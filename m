From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/40] odp-dpdk: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:14 +0000
Message-ID: <271568.patch.8d58adb5b57a@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/8d58adb5b57a07460efa5da144ef97e0ed6bef9c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473

I added `zstd` as it did not compile without it.
---
 pkgs/os-specific/linux/odp-dpdk/default.nix | 22 +++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/odp-dpdk/default.nix b/pkgs/os-specific/linux/odp-dpdk/default.nix
index 7ac560824db8..10dd46125d1e 100644
--- a/pkgs/os-specific/linux/odp-dpdk/default.nix
+++ b/pkgs/os-specific/linux/odp-dpdk/default.nix
@@ -2,18 +2,19 @@
 , stdenv
 , fetchurl
 , autoreconfHook
-, pkg-config
 , dpdk
+, elfutils
+, jansson
 , libbpf
+, libbsd
 , libconfig
+, libnl
 , libpcap
 , numactl
 , openssl
+, pkg-config
 , zlib
-, libbsd
-, libelf
-, jansson
-, libnl
+, zstd
 }:
 
 stdenv.mkDerivation rec {
@@ -32,16 +33,17 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     dpdk
+    elfutils
+    jansson
+    libbpf
+    libbsd
     libconfig
+    libnl
     libpcap
     numactl
     openssl
     zlib
-    libbsd
-    libelf
-    jansson
-    libbpf
-    libnl
+    zstd
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [

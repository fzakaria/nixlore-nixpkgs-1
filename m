From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: optional LDAP support
Date: Tue, 06 Feb 2024 19:28:51 +0000
Message-ID: <286793.patch.1cd25ffd5faf@nixpkgs.nixlore.dev>
In-Reply-To: <286793@nixpkgs.nixlore.dev>
References: <286793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286793/commits/1cd25ffd5faf7fa7f3d6ec44533f5428441854c8
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nfs-utils/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
index 4fde1dcf910d..1ea06a8fa400 100644
--- a/pkgs/os-specific/linux/nfs-utils/default.nix
+++ b/pkgs/os-specific/linux/nfs-utils/default.nix
@@ -1,7 +1,9 @@
 { stdenv, fetchurl, fetchpatch, lib, pkg-config, util-linux, libcap, libtirpc, libevent
 , sqlite, libkrb5, kmod, libuuid, keyutils, lvm2, systemd, coreutils, tcp_wrappers
 , python3, buildPackages, nixosTests, rpcsvc-proto
+, openldap, cyrus_sasl, openssl_legacy
 , enablePython ? true
+, enableLDAP ? false
 }:
 
 let
@@ -26,7 +28,13 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libtirpc libcap libevent sqlite lvm2
     libuuid keyutils libkrb5 tcp_wrappers
-  ] ++ lib.optional enablePython python3;
+  ] ++ lib.optional enablePython python3
+  ++ lib.optionals enableLDAP [
+    openldap
+    (cyrus_sasl.override {
+      openssl = openssl_legacy;
+    })
+  ];
 
   enableParallelBuilding = true;
 
@@ -47,7 +55,7 @@ stdenv.mkDerivation rec {
       "--with-pluginpath=${placeholder "lib"}/lib/libnfsidmap" # this installs libnfsidmap
       "--with-rpcgen=${buildPackages.rpcsvc-proto}/bin/rpcgen"
       "--with-modprobedir=${placeholder "out"}/etc/modprobe.d"
-    ];
+    ] ++ lib.optional enableLDAP "--enable-ldap";
 
   patches = lib.optionals stdenv.hostPlatform.isMusl [
     # http://openwall.com/lists/musl/2015/08/18/10

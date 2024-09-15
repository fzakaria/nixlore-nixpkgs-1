From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: optional LDAP support
Date: Sun, 15 Sep 2024 19:22:19 +0000
Message-ID: <342130.patch.a6a8bdf09c1e@nixpkgs.nixlore.dev>
In-Reply-To: <342130@nixpkgs.nixlore.dev>
References: <342130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342130/commits/a6a8bdf09c1eb14b25a9b1efb8c67e30a2a07200
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nfs-utils/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
index 89f4ae7c97f2..74f560992ade 100644
--- a/pkgs/os-specific/linux/nfs-utils/default.nix
+++ b/pkgs/os-specific/linux/nfs-utils/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, fetchpatch, lib, pkg-config, util-linux, libcap, libtirpc, libevent
 , sqlite, libkrb5, kmod, libuuid, keyutils, lvm2, systemd, coreutils, tcp_wrappers
-, python3, buildPackages, nixosTests, rpcsvc-proto, openldap, libxml2
+, python3, buildPackages, nixosTests, rpcsvc-proto, openldap, cyrus_sasl, libxml2
 , enablePython ? true, enableLdap ? true
 }:
 
@@ -27,7 +27,10 @@ stdenv.mkDerivation rec {
     libtirpc libcap libevent sqlite lvm2
     libuuid keyutils libkrb5 tcp_wrappers libxml2
   ] ++ lib.optional enablePython python3
-    ++ lib.optional enableLdap  openldap;
+  ++ lib.optionals enableLdap [
+    openldap
+    cyrus_sasl
+  ];
 
   enableParallelBuilding = true;
 
@@ -48,7 +51,7 @@ stdenv.mkDerivation rec {
       "--with-pluginpath=${placeholder "lib"}/lib/libnfsidmap" # this installs libnfsidmap
       "--with-rpcgen=${buildPackages.rpcsvc-proto}/bin/rpcgen"
       "--with-modprobedir=${placeholder "out"}/etc/modprobe.d"
-    ] ++ lib.optional enableLdap "--with-ldap";
+    ] ++ lib.optional enableLdap "--enable-ldap";
 
   patches = lib.optionals stdenv.hostPlatform.isMusl [
     # http://openwall.com/lists/musl/2015/08/18/10

From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pdns: format with nixfmt
Date: Sat, 28 Sep 2024 18:13:47 +0000
Message-ID: <345153.patch.0b3959c42406@nixpkgs.nixlore.dev>
In-Reply-To: <345153@nixpkgs.nixlore.dev>
References: <345153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345153/commits/0b3959c4240691288927366cc254f0a151ee4569
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/pdns/default.nix | 78 +++++++++++++++++++------------
 1 file changed, 49 insertions(+), 29 deletions(-)

diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
index 4948939d9574..17f351628e5a 100644
--- a/pkgs/servers/dns/pdns/default.nix
+++ b/pkgs/servers/dns/pdns/default.nix
@@ -1,24 +1,25 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, nixosTests
-, boost
-, yaml-cpp
-, libsodium
-, sqlite
-, protobuf
-, openssl
-, systemd
-, mariadb-connector-c
-, postgresql
-, lua
-, openldap
-, geoip
-, curl
-, unixODBC
-, lmdb
-, tinycdb
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  nixosTests,
+  boost,
+  yaml-cpp,
+  libsodium,
+  sqlite,
+  protobuf,
+  openssl,
+  systemd,
+  mariadb-connector-c,
+  postgresql,
+  lua,
+  openldap,
+  geoip,
+  curl,
+  unixODBC,
+  lmdb,
+  tinycdb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,10 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Configure phase requires 64-bit time_t even on 32-bit platforms.
-  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.hostPlatform.is32bit [
-    "-D_TIME_BITS=64"
-    "-D_FILE_OFFSET_BITS=64"
-  ]);
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.hostPlatform.is32bit [
+      "-D_TIME_BITS=64"
+      "-D_FILE_OFFSET_BITS=64"
+    ]
+  );
 
   configureFlags = [
     (lib.enableFeature false "silent-rules")
@@ -70,9 +73,22 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature true "sqlite3")
     (lib.withFeatureAs true "libcrypto" (lib.getDev openssl))
     (lib.withFeatureAs true "modules" "")
-    (lib.withFeatureAs true "dynmodules" (lib.concatStringsSep " " [
-      "bind" "geoip" "gmysql" "godbc" "gpgsql" "gsqlite3" "ldap" "lmdb" "lua2" "pipe" "remote" "tinydns"
-    ]))
+    (lib.withFeatureAs true "dynmodules" (
+      lib.concatStringsSep " " [
+        "bind"
+        "geoip"
+        "gmysql"
+        "godbc"
+        "gpgsql"
+        "gsqlite3"
+        "ldap"
+        "lmdb"
+        "lua2"
+        "pipe"
+        "remote"
+        "tinydns"
+      ]
+    ))
     "sysconfdir=/etc/pdns"
   ];
 
@@ -96,6 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ mic92 disassembler nickcao ];
+    maintainers = with maintainers; [
+      mic92
+      disassembler
+      nickcao
+    ];
   };
 })

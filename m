From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: add missing dependencies
Date: Mon, 10 Mar 2025 13:03:03 +0000
Message-ID: <388678.patch.cb4f85ad0c01@nixpkgs.nixlore.dev>
In-Reply-To: <388678@nixpkgs.nixlore.dev>
References: <388678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388678/commits/cb4f85ad0c01f9b31518b5036e111820daae936c
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dovecot/default.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index 7cc1226453b5..c85bbd728840 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -2,13 +2,17 @@
   stdenv,
   lib,
   fetchurl,
+  flex,
+  bison,
   perl,
   pkg-config,
   systemd,
   openssl,
   bzip2,
-  zlib,
   lz4,
+  zlib,
+  zstd,
+  xz,
   inotify-tools,
   pam,
   libcap,
@@ -22,6 +26,12 @@
   cyrus_sasl,
   nixosTests,
   fetchpatch,
+  rpcsvc-proto,
+  libtirpc,
+  withApparmor ? false,
+  libapparmor,
+  withUnwind ? false,
+  libunwind,
   # Auth modules
   withMySQL ? false,
   libmysqlclient,
@@ -38,15 +48,20 @@ stdenv.mkDerivation rec {
   version = "2.3.21.1";
 
   nativeBuildInputs = [
+    flex
+    bison
     perl
     pkg-config
-  ];
+  ] ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
+
   buildInputs =
     [
       openssl
       bzip2
-      zlib
       lz4
+      zlib
+      zstd
+      xz
       clucene_core_2
       icu75
       libexttextcat
@@ -61,6 +76,9 @@ stdenv.mkDerivation rec {
       libcap
       inotify-tools
     ]
+    ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) libtirpc
+    ++ lib.optional withApparmor libapparmor
+    ++ lib.optional withUnwind libunwind
     ++ lib.optional withMySQL libmysqlclient
     ++ lib.optional withPgSQL libpq
     ++ lib.optional withSQLite sqlite

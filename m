From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: add option withLDAP
Date: Thu, 13 Mar 2025 18:31:53 +0000
Message-ID: <389588.patch.6b213e13bf29@nixpkgs.nixlore.dev>
In-Reply-To: <389588@nixpkgs.nixlore.dev>
References: <389588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389588/commits/6b213e13bf29dcc76d4b1bf6d40d4312f94bd68b
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dovecot/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index 0d5aeb1bde91..516b777b836b 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -20,7 +20,6 @@
   clucene_core_2,
   icu75,
   libexttextcat,
-  openldap,
   libsodium,
   libstemmer,
   cyrus_sasl,
@@ -30,6 +29,8 @@
   libtirpc,
   withApparmor ? false,
   libapparmor,
+  withLDAP ? true,
+  openldap,
   withUnwind ? false,
   libunwind,
   # Auth modules
@@ -65,7 +66,6 @@ stdenv.mkDerivation rec {
       clucene_core_2
       icu75
       libexttextcat
-      openldap
       libsodium
       libstemmer
       cyrus_sasl.dev
@@ -78,6 +78,7 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) libtirpc
     ++ lib.optional withApparmor libapparmor
+    ++ lib.optional withLDAP openldap
     ++ lib.optional withUnwind libunwind
     ++ lib.optional withMySQL libmysqlclient
     ++ lib.optional withPgSQL libpq
@@ -142,12 +143,10 @@ stdenv.mkDerivation rec {
       # We need this so utilities default to reading /etc/dovecot/dovecot.conf file.
       "--sysconfdir=/etc"
       "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
-      "--with-ldap"
       "--with-ssl=openssl"
       "--with-zlib"
       "--with-bzlib"
       "--with-lz4"
-      "--with-ldap"
       "--with-lucene"
       "--with-icu"
       "--with-textcat"
@@ -170,10 +169,11 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optional stdenv.hostPlatform.isLinux "--with-systemd"
     ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-static"
+    ++ lib.optional withLDAP "--with-ldap"
+    ++ lib.optional withLua "--with-lua"
     ++ lib.optional withMySQL "--with-mysql"
     ++ lib.optional withPgSQL "--with-pgsql"
-    ++ lib.optional withSQLite "--with-sqlite"
-    ++ lib.optional withLua "--with-lua";
+    ++ lib.optional withSQLite "--with-sqlite";
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 

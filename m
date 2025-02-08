From: "euxane" <euxane.trangirard@euxane.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dovecot: build with textcat
Date: Sat, 08 Feb 2025 22:35:54 +0000
Message-ID: <380480.patch.dc34eae150b1@nixpkgs.nixlore.dev>
In-Reply-To: <380480@nixpkgs.nixlore.dev>
References: <380480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380480/commits/dc34eae150b1f4cc1b5dac063e1bb6f88142b545
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the integrated Full-Text Search plugin to detect languages
when indexing.

(cherry picked from commit 788d769a642ba5e8bf856cf569f4d4ea9dba4725)
---
 pkgs/servers/mail/dovecot/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index ebfb9be622c6..1eab18bc5fac 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -15,6 +15,7 @@
   coreutils,
   clucene_core_2,
   icu,
+  libexttextcat,
   openldap,
   libsodium,
   libstemmer,
@@ -48,6 +49,7 @@ stdenv.mkDerivation rec {
       lz4
       clucene_core_2
       icu
+      libexttextcat
       openldap
       libsodium
       libstemmer
@@ -131,6 +133,7 @@ stdenv.mkDerivation rec {
       "--with-ldap"
       "--with-lucene"
       "--with-icu"
+      "--with-textcat"
     ]
     ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
       "i_cv_epoll_works=${if stdenv.hostPlatform.isLinux then "yes" else "no"}"

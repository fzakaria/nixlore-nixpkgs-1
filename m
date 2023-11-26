From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kamailio: add TLS support
Date: Sun, 26 Nov 2023 21:50:58 +0000
Message-ID: <270278.patch.a8f126d72d93@nixpkgs.nixlore.dev>
In-Reply-To: <270278@nixpkgs.nixlore.dev>
References: <270278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270278/commits/a8f126d72d938d08959ced20894ba8cd2b2bdcac
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b8d3c6c6179453b53398d5ec4c1a3693fae38d0)
---
 pkgs/servers/sip/kamailio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sip/kamailio/default.nix b/pkgs/servers/sip/kamailio/default.nix
index 129bc9f9b515..2732216cc15f 100644
--- a/pkgs/servers/sip/kamailio/default.nix
+++ b/pkgs/servers/sip/kamailio/default.nix
@@ -16,6 +16,7 @@
 , coreutils
 , gdb
 , gnused
+, openssl
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     mariadb-connector-c
     pcre
+    openssl
   ];
 
   nativeBuildInputs = [
@@ -65,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     "pua_xmpp"
     "regex"
     "rls"
+    "tls"
     "xcap_client"
     "xcap_server"
   ];

From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kamailio: make "modules" customiziable by overrideAttrs
Date: Sun, 26 Nov 2023 21:50:56 +0000
Message-ID: <270278.patch.4af6579fe510@nixpkgs.nixlore.dev>
In-Reply-To: <270278@nixpkgs.nixlore.dev>
References: <270278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270278/commits/4af6579fe51088ec4165dc88cafbb2d8fc205b7a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f3a21f0e9f2b23efce8af4a44ae968446ebcb91)
---
 pkgs/servers/sip/kamailio/default.nix | 60 ++++++++++++++-------------
 1 file changed, 31 insertions(+), 29 deletions(-)

diff --git a/pkgs/servers/sip/kamailio/default.nix b/pkgs/servers/sip/kamailio/default.nix
index 5fd4a63281c0..11a7a3346d6f 100644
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
@@ -42,37 +44,37 @@ stdenv.mkDerivation (finalAttrs: {
     flex
   ];
 
-  configurePhase = let
-    modules = [
-      "db_mysql"
-      "dialplan"
-      "jsonrpcc"
-      "json"
-      "lcr"
-      "presence"
-      "presence_conference"
-      "presence_dialoginfo"
-      "presence_mwi"
-      "presence_profile"
-      "presence_reginfo"
-      "presence_xml"
-      "pua"
-      "pua_bla"
-      "pua_dialoginfo"
-      "pua_json"
-      "pua_reginfo"
-      "pua_rpc"
-      "pua_usrloc"
-      "pua_xmpp"
-      "regex"
-      "rls"
-      "xcap_client"
-      "xcap_server"
-    ];
-   in ''
+  modules = [
+    "db_mysql"
+    "dialplan"
+    "jsonrpcc"
+    "json"
+    "lcr"
+    "presence"
+    "presence_conference"
+    "presence_dialoginfo"
+    "presence_mwi"
+    "presence_profile"
+    "presence_reginfo"
+    "presence_xml"
+    "pua"
+    "pua_bla"
+    "pua_dialoginfo"
+    "pua_json"
+    "pua_reginfo"
+    "pua_rpc"
+    "pua_usrloc"
+    "pua_xmpp"
+    "regex"
+    "rls"
+    "xcap_client"
+    "xcap_server"
+  ];
+
+  configurePhase = ''
     runHook preConfigure
 
-    make PREFIX="$out" include_modules="${lib.concatStringsSep " " modules}" cfg
+    make PREFIX="$out" include_modules="${lib.concatStringsSep " " finalAttrs.modules}" cfg
 
     runHook postConfigure
   '';

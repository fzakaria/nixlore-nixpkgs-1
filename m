From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ejabberd: nixfmt
Date: Thu, 24 Oct 2024 09:20:55 +0000
Message-ID: <350903.patch.e631a63cfa43@nixpkgs.nixlore.dev>
In-Reply-To: <350903@nixpkgs.nixlore.dev>
References: <350903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350903/commits/e631a63cfa43d578c43d6f3953bf01fb334b5df5
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix    | 123 ++++++++++++++++++------
 pkgs/by-name/ej/ejabberd/rebar-deps.nix |  43 +++++++--
 2 files changed, 127 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index d6dab1fef44b..43feb0c855f4 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -1,27 +1,56 @@
-{ stdenv, makeWrapper, lib, fetchurl, libpng, libjpeg, libwebp
-, erlang, openssl, expat, libyaml, bash, gnused, gnugrep, coreutils, util-linux, procps, gd
-, autoreconfHook
-, gawk
-, rebar3WithPlugins
-, fetchFromGitHub
-, fetchgit
-, fetchHex
-, beamPackages
-, nixosTests
-, withMysql ? false
-, withPgsql ? false
-, withSqlite ? false, sqlite
-, withPam ? false, pam
-, withZlib ? true, zlib
-, withSip ? false
-, withLua ? false
-, withTools ? false
-, withRedis ? false
-, withImagemagick ? false, imagemagick
+{
+  stdenv,
+  makeWrapper,
+  lib,
+  fetchurl,
+  libpng,
+  libjpeg,
+  libwebp,
+  erlang,
+  openssl,
+  expat,
+  libyaml,
+  bash,
+  gnused,
+  gnugrep,
+  coreutils,
+  util-linux,
+  procps,
+  gd,
+  autoreconfHook,
+  gawk,
+  rebar3WithPlugins,
+  fetchFromGitHub,
+  fetchgit,
+  fetchHex,
+  beamPackages,
+  nixosTests,
+  withMysql ? false,
+  withPgsql ? false,
+  withSqlite ? false,
+  sqlite,
+  withPam ? false,
+  pam,
+  withZlib ? true,
+  zlib,
+  withSip ? false,
+  withLua ? false,
+  withTools ? false,
+  withRedis ? false,
+  withImagemagick ? false,
+  imagemagick,
 }:
 
 let
-  ctlpath = lib.makeBinPath [ bash gnused gnugrep gawk coreutils util-linux procps ];
+  ctlpath = lib.makeBinPath [
+    bash
+    gnused
+    gnugrep
+    gawk
+    coreutils
+    util-linux
+    procps
+  ];
 
   provider_asn1 = beamPackages.buildRebar3 {
     name = "provider_asn1";
@@ -44,7 +73,8 @@ let
     beamDeps = [ ];
   };
 
-  allBeamDeps = import ./rebar-deps.nix {  # TODO(@chuangzhu) add updateScript
+  allBeamDeps = import ./rebar-deps.nix {
+    # TODO(@chuangzhu) add updateScript
     inherit fetchHex fetchgit fetchFromGitHub;
     builder = lib.makeOverridable beamPackages.buildRebar3;
 
@@ -55,7 +85,12 @@ let
       stringprep = prev.stringprep.override { buildPlugins = [ beamPackages.pc ]; };
       p1_acme = prev.p1_acme.override { buildPlugins = [ beamPackages.pc ]; };
       eimp = prev.eimp.override {
-        buildInputs = [ gd libwebp libpng libjpeg ];
+        buildInputs = [
+          gd
+          libwebp
+          libpng
+          libjpeg
+        ];
         buildPlugins = [ beamPackages.pc ];
       };
       fast_tls = prev.fast_tls.override {
@@ -71,7 +106,10 @@ let
         buildPlugins = [ beamPackages.pc ];
       };
       xmpp = prev.xmpp.override {
-        buildPlugins = [ beamPackages.pc provider_asn1 ];
+        buildPlugins = [
+          beamPackages.pc
+          provider_asn1
+        ];
       };
       # Optional deps
       sqlite3 = prev.sqlite3.override {
@@ -91,19 +129,35 @@ let
     };
   };
 
-  beamDeps = builtins.removeAttrs allBeamDeps [ "sqlite3" "p1_pgsql" "p1_mysql" "luerl" "esip" "eredis" "epam" "ezlib" ];
+  beamDeps = builtins.removeAttrs allBeamDeps [
+    "sqlite3"
+    "p1_pgsql"
+    "p1_mysql"
+    "luerl"
+    "esip"
+    "eredis"
+    "epam"
+    "ezlib"
+  ];
 
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "ejabberd";
   version = "24.07";
 
   nativeBuildInputs = [
     makeWrapper
     autoreconfHook
-    (rebar3WithPlugins { plugins = [ provider_asn1 rebar3_hex ]; })
+    (rebar3WithPlugins {
+      plugins = [
+        provider_asn1
+        rebar3_hex
+      ];
+    })
   ];
 
-  buildInputs = [ erlang ]
+  buildInputs =
+    [ erlang ]
     ++ builtins.attrValues beamDeps
     ++ lib.optional withMysql allBeamDeps.p1_mysql
     ++ lib.optional withPgsql allBeamDeps.p1_pgsql
@@ -112,8 +166,7 @@ in stdenv.mkDerivation rec {
     ++ lib.optional withZlib allBeamDeps.ezlib
     ++ lib.optional withSip allBeamDeps.esip
     ++ lib.optional withLua allBeamDeps.luerl
-    ++ lib.optional withRedis allBeamDeps.eredis
-  ;
+    ++ lib.optional withRedis allBeamDeps.eredis;
 
   src = fetchurl {
     url = "https://www.process-one.net/downloads/downloads-action.php?file=/${version}/ejabberd-${version}.tar.gz";
@@ -153,7 +206,9 @@ in stdenv.mkDerivation rec {
       -e '2iexport PATH=${ctlpath}:$PATH' \
       -e "s,\(^ *ERL_LIBS=.*\),\1:$ERL_LIBS," \
       $out/sbin/ejabberdctl
-    ${lib.optionalString withImagemagick ''wrapProgram $out/lib/ejabberd-*/priv/bin/captcha.sh --prefix PATH : "${lib.makeBinPath [ imagemagick ]}"''}
+    ${lib.optionalString withImagemagick ''wrapProgram $out/lib/ejabberd-*/priv/bin/captcha.sh --prefix PATH : "${
+      lib.makeBinPath [ imagemagick ]
+    }"''}
   '';
 
   meta = with lib; {
@@ -162,6 +217,10 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     homepage = "https://www.ejabberd.im";
     platforms = platforms.linux;
-    maintainers = with maintainers; [ sander abbradar chuangzhu ];
+    maintainers = with maintainers; [
+      sander
+      abbradar
+      chuangzhu
+    ];
   };
 }
diff --git a/pkgs/by-name/ej/ejabberd/rebar-deps.nix b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
index db5899e27115..423dd5592639 100644
--- a/pkgs/by-name/ej/ejabberd/rebar-deps.nix
+++ b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
@@ -1,6 +1,14 @@
 # Generated by rebar3_nix
-let fetchOnly = { src, ... }: src;
-in { builder ? fetchOnly, fetchHex, fetchgit, fetchFromGitHub, overrides ? (x: y: { }) }:
+let
+  fetchOnly = { src, ... }: src;
+in
+{
+  builder ? fetchOnly,
+  fetchHex,
+  fetchgit,
+  fetchFromGitHub,
+  overrides ? (x: y: { }),
+}:
 let
   self = packages // (overrides self packages);
   packages = with self; {
@@ -52,7 +60,14 @@ let
         version = "1.8.3";
         sha256 = "sha256-7XAGX5qJqBjc/0O3TAgMnn9PFBThBRvt23KA24Ca9xE=";
       };
-      beamDeps = [ ezlib fast_tls fast_xml idna p1_utils stringprep ];
+      beamDeps = [
+        ezlib
+        fast_tls
+        fast_xml
+        idna
+        p1_utils
+        stringprep
+      ];
     };
     stun = builder {
       name = "stun";
@@ -62,7 +77,10 @@ let
         version = "1.2.14";
         sha256 = "sha256-4TSAext6jf/ZTmTu/uAOZce0BC89FOFvj0NWbSA3FYM=";
       };
-      beamDeps = [ fast_tls p1_utils ];
+      beamDeps = [
+        fast_tls
+        p1_utils
+      ];
     };
     stringprep = builder {
       name = "stringprep";
@@ -142,7 +160,13 @@ let
         version = "1.0.23";
         sha256 = "sha256-jOGW8m49IuoQt4CRIpUEZYeMEn+Adn4yUgeu1+jQ3Vk=";
       };
-      beamDeps = [ base64url idna jiffy jose yconf ];
+      beamDeps = [
+        base64url
+        idna
+        jiffy
+        jose
+        yconf
+      ];
     };
     mqtree = builder {
       name = "mqtree";
@@ -232,7 +256,11 @@ let
         version = "1.0.54";
         sha256 = "sha256-gYevgZ1yWc2t2vaXJsI572BMmwsCmKXy0+aHv14iN+4=";
       };
-      beamDeps = [ fast_tls p1_utils stun ];
+      beamDeps = [
+        fast_tls
+        p1_utils
+        stun
+      ];
     };
     eredis = builder {
       name = "eredis";
@@ -275,4 +303,5 @@ let
       beamDeps = [ p1_utils ];
     };
   };
-in self
+in
+self

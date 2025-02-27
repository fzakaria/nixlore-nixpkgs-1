From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_ocamlPackages.arp:_3.1.1_=E2=86=92_4.0.0?=
Date: Thu, 27 Feb 2025 08:07:02 +0000
Message-ID: <385499.patch.1e9f22f118be@nixpkgs.nixlore.dev>
In-Reply-To: <385499@nixpkgs.nixlore.dev>
References: <385499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385499/commits/1e9f22f118be8661049bf1391b52ed59912db014
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.tcpip: 8.2.0 → 9.0.0
---
 .../development/ocaml-modules/arp/default.nix | 25 +++++--------------
 .../ocaml-modules/dns/resolver.nix            |  2 ++
 .../ocaml-modules/tcpip/default.nix           | 21 ++++++----------
 3 files changed, 16 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/ocaml-modules/arp/default.nix b/pkgs/development/ocaml-modules/arp/default.nix
index af1f2380a28b..e1585623147e 100644
--- a/pkgs/development/ocaml-modules/arp/default.nix
+++ b/pkgs/development/ocaml-modules/arp/default.nix
@@ -10,32 +10,23 @@
   logs,
   lwt,
   macaddr,
-  mirage-time,
+  mirage-sleep,
   alcotest,
-  mirage-clock-unix,
-  mirage-flow,
-  mirage-random,
-  mirage-random-test,
-  mirage-time-unix,
+  bos,
   mirage-vnetif,
-  bisect_ppx,
 }:
 
 buildDunePackage rec {
   pname = "arp";
-  version = "3.1.1";
+  version = "4.0.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
-    hash = "sha256-6jPFiene6jAPtivCugtVfP3+6k9A5gBoWzpoxoaPBvE=";
+    hash = "sha256-C2Bh/2NwZqCJEidCnkhwRMoW3AsbQtvwdFh9IiJkDaU=";
   };
 
   minimalOCamlVersion = "4.08";
 
-  nativeBuildInputs = [
-    bisect_ppx
-  ];
-
   propagatedBuildInputs = [
     cstruct
     duration
@@ -44,18 +35,14 @@ buildDunePackage rec {
     logs
     lwt
     macaddr
-    mirage-time
+    mirage-sleep
   ];
 
   ## NOTE: As of 18 april 2023 and ARP version 3.0.0, tests fail on Darwin.
   doCheck = !stdenv.hostPlatform.isDarwin;
   checkInputs = [
     alcotest
-    mirage-clock-unix
-    mirage-flow
-    mirage-random
-    mirage-random-test
-    mirage-time-unix
+    bos
     mirage-vnetif
   ];
 
diff --git a/pkgs/development/ocaml-modules/dns/resolver.nix b/pkgs/development/ocaml-modules/dns/resolver.nix
index 3fb9446f7ac3..c647aa49aa47 100644
--- a/pkgs/development/ocaml-modules/dns/resolver.nix
+++ b/pkgs/development/ocaml-modules/dns/resolver.nix
@@ -13,6 +13,7 @@
   tcpip,
   tls,
   tls-mirage,
+  mirage-crypto-rng-mirage,
   dnssec,
   alcotest,
 }:
@@ -37,6 +38,7 @@ buildDunePackage {
     tcpip
     tls
     tls-mirage
+    mirage-crypto-rng-mirage
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/tcpip/default.nix b/pkgs/development/ocaml-modules/tcpip/default.nix
index d72332b83248..5ca99b287b91 100644
--- a/pkgs/development/ocaml-modules/tcpip/default.nix
+++ b/pkgs/development/ocaml-modules/tcpip/default.nix
@@ -6,9 +6,9 @@
   cstruct,
   cstruct-lwt,
   mirage-net,
-  mirage-clock,
-  mirage-crypto-rng-mirage,
-  mirage-time,
+  mirage-mtime,
+  mirage-crypto-rng,
+  mirage-sleep,
   macaddr,
   macaddr-cstruct,
   fmt,
@@ -22,10 +22,8 @@
   mirage-flow,
   mirage-vnetif,
   pcap-format,
-  mirage-clock-unix,
   arp,
   ipaddr-cstruct,
-  mirage-crypto-rng,
   lru,
   metrics,
   withFreestanding ? false,
@@ -34,11 +32,11 @@
 
 buildDunePackage rec {
   pname = "tcpip";
-  version = "8.2.0";
+  version = "9.0.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
-    hash = "sha256-kW5oirqJdnbERNuBKfSWOtc5+NG+Yx2eAJxiKLS31u0=";
+    hash = "sha256-WTd+01kIDY2pSuyRR0pTO62VXBK+eYJ77IU8y0ltZZo=";
   };
 
   nativeBuildInputs = [
@@ -50,9 +48,9 @@ buildDunePackage rec {
       cstruct
       cstruct-lwt
       mirage-net
-      mirage-clock
-      mirage-crypto-rng-mirage
-      mirage-time
+      mirage-mtime
+      mirage-crypto-rng
+      mirage-sleep
       ipaddr-cstruct
       macaddr
       macaddr-cstruct
@@ -75,11 +73,8 @@ buildDunePackage rec {
   doCheck = true;
   checkInputs = [
     alcotest
-    mirage-crypto-rng
-    mirage-flow
     mirage-vnetif
     pcap-format
-    mirage-clock-unix
   ];
   __darwinAllowLocalNetworking = true;
 

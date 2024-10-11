From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_ocamlPackages.mirage-crypto:_0.11.3_=E2=86=92_1.1.0?=
Date: Fri, 11 Oct 2024 20:01:30 +0000
Message-ID: <347977.patch.fff7dc3fb5c2@nixpkgs.nixlore.dev>
In-Reply-To: <347977@nixpkgs.nixlore.dev>
References: <347977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347977/commits/fff7dc3fb5c23bb31f0d243111ee5cd74c412a3d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.asn1-combinators: 0.2.6 → 0.3.1
ocamlPackages.awa: 0.3.1 → 0.4.0
ocamlPackages.ca-certs: 0.2.3 → 1.0.0
ocamlPackages.ca-certs-nss: 3.101 → 3.103
ocamlPackages.conduit: 6.2.3 → 7.0.0
ocamlPackages.dns: 8.0.0 → 9.0.0
ocamlPackages.erm_xmpp: 0.3+20220404 → 0.3+20241009
ocamlPackages.git: 3.16.1 → 3.17.0
ocamlPackages.hkdf: 1.0.4 → 2.0.0
ocamlPackages.http-mirage-client: 0.0.6 → 0.0.7
ocamlPackages.letsencrypt: 0.5.1 → 1.0.0
ocamlPackages.paf: 0.6.0 → 0.7.0
ocamlPackages.pbkdf: 1.2.0 → 2.0.0
ocamlPackages.randomconv: 0.1.3 → 0.2.0
ocamlPackages.tcpip: 8.1.0 → 8.2.0
ocamlPackages.tls: 0.17.5 → 1.0.1
ocamlPackages.x509: 0.16.5 → 1.0.2

ocamlPackages.mrmime: disable tests

ocamlPackages.chacha: mark as broken
ocamlPackages.opium: mark as broken
ocamlPackages.otr: mark as broken
ocamlPackages.riot: mark as broken
---
 .../ocaml-modules/asn1-combinators/default.nix   | 12 ++++++------
 pkgs/development/ocaml-modules/awa/default.nix   | 15 +++++----------
 pkgs/development/ocaml-modules/awa/mirage.nix    |  2 --
 .../ocaml-modules/ca-certs-nss/default.nix       |  6 ++----
 .../ocaml-modules/ca-certs/default.nix           |  6 ++----
 .../development/ocaml-modules/chacha/default.nix |  4 +---
 pkgs/development/ocaml-modules/conduit/async.nix |  7 +++----
 .../ocaml-modules/conduit/default.nix            | 10 +++++-----
 .../ocaml-modules/conduit/lwt-unix.nix           |  3 +--
 pkgs/development/ocaml-modules/conduit/lwt.nix   |  4 ++--
 .../development/ocaml-modules/conduit/mirage.nix |  8 ++++----
 pkgs/development/ocaml-modules/dns/certify.nix   |  8 +++-----
 pkgs/development/ocaml-modules/dns/cli.nix       |  5 ++---
 .../development/ocaml-modules/dns/client-lwt.nix |  4 ++--
 .../ocaml-modules/dns/client-mirage.nix          |  4 ++--
 pkgs/development/ocaml-modules/dns/default.nix   | 10 +++++-----
 pkgs/development/ocaml-modules/dns/dnssec.nix    |  3 ---
 pkgs/development/ocaml-modules/dns/mirage.nix    |  1 -
 pkgs/development/ocaml-modules/dns/resolver.nix  |  1 -
 pkgs/development/ocaml-modules/dns/server.nix    |  1 -
 pkgs/development/ocaml-modules/dns/stub.nix      |  5 ++---
 pkgs/development/ocaml-modules/dns/tsig.nix      |  5 ++---
 .../ocaml-modules/erm_xmpp/default.nix           | 10 +++++-----
 pkgs/development/ocaml-modules/git/default.nix   |  8 ++++----
 pkgs/development/ocaml-modules/git/paf.nix       |  2 --
 pkgs/development/ocaml-modules/git/unix.nix      | 16 +++++++---------
 pkgs/development/ocaml-modules/hkdf/default.nix  | 13 ++++++-------
 .../ocaml-modules/http-mirage-client/default.nix |  4 ++--
 .../ocaml-modules/letsencrypt/app.nix            |  3 ---
 .../ocaml-modules/letsencrypt/default.nix        | 15 ++++++---------
 .../ocaml-modules/letsencrypt/dns.nix            |  1 -
 .../ocaml-modules/letsencrypt/mirage.nix         |  2 --
 .../ocaml-modules/mirage-crypto/default.nix      | 16 +++++-----------
 .../ocaml-modules/mirage-crypto/ec.nix           | 10 ++++------
 .../ocaml-modules/mirage-crypto/pk.nix           | 14 +++++---------
 .../ocaml-modules/mirage-crypto/rng-mirage.nix   |  8 ++++----
 .../ocaml-modules/mirage-crypto/rng.nix          | 10 ++++------
 .../development/ocaml-modules/mrmime/default.nix |  3 ++-
 pkgs/development/ocaml-modules/opium/default.nix |  2 +-
 pkgs/development/ocaml-modules/otr/default.nix   |  3 +--
 pkgs/development/ocaml-modules/paf/default.nix   |  4 ++--
 pkgs/development/ocaml-modules/pbkdf/default.nix | 13 ++++++-------
 .../ocaml-modules/randomconv/default.nix         | 12 +++++-------
 pkgs/development/ocaml-modules/riot/default.nix  |  1 +
 pkgs/development/ocaml-modules/tcpip/default.nix |  8 ++++----
 pkgs/development/ocaml-modules/tls/async.nix     |  3 +--
 pkgs/development/ocaml-modules/tls/default.nix   | 10 ++++------
 pkgs/development/ocaml-modules/tls/lwt.nix       |  3 +--
 pkgs/development/ocaml-modules/tls/mirage.nix    |  3 +--
 pkgs/development/ocaml-modules/x509/default.nix  | 14 ++++++--------
 50 files changed, 136 insertions(+), 199 deletions(-)

diff --git a/pkgs/development/ocaml-modules/asn1-combinators/default.nix b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
index a8e8a9cc847f..822c4056e259 100644
--- a/pkgs/development/ocaml-modules/asn1-combinators/default.nix
+++ b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
@@ -1,20 +1,20 @@
 { lib, buildDunePackage, fetchurl
-, cstruct, zarith, bigarray-compat, stdlib-shims, ptime, alcotest
+, ptime
+, alcotest
 }:
 
 buildDunePackage rec {
   minimalOCamlVersion = "4.08";
-  duneVersion = "3";
 
   pname = "asn1-combinators";
-  version = "0.2.6";
+  version = "0.3.1";
 
   src = fetchurl {
-    url = "https://github.com/mirleft/ocaml-asn1-combinators/releases/download/v${version}/asn1-combinators-v${version}.tbz";
-    sha256 = "sha256-ASreDYhp72IQY3UsHPjqAm9rxwL+0Q35r1ZojikbGpE=";
+    url = "https://github.com/mirleft/ocaml-asn1-combinators/releases/download/v${version}/asn1-combinators-${version}.tbz";
+    hash = "sha256-+imExupuHhxP4gM/AWWvYRljwkAM4roFEAS3ffxVfE4=";
   };
 
-  propagatedBuildInputs = [ cstruct zarith bigarray-compat stdlib-shims ptime ];
+  propagatedBuildInputs = [ ptime ];
 
   doCheck = true;
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/awa/default.nix b/pkgs/development/ocaml-modules/awa/default.nix
index 9cdc9e4cad2a..02e789de5672 100644
--- a/pkgs/development/ocaml-modules/awa/default.nix
+++ b/pkgs/development/ocaml-modules/awa/default.nix
@@ -1,31 +1,26 @@
 { lib, buildDunePackage, fetchurl
-, ppx_sexp_conv
 , mirage-crypto, mirage-crypto-ec, mirage-crypto-rng, mirage-crypto-pk
-, x509, cstruct, cstruct-unix, cstruct-sexp, sexplib, eqaf-cstruct
+, x509, cstruct, cstruct-unix, eqaf
 , mtime, logs, fmt, cmdliner, base64
 , zarith
 }:
 
 buildDunePackage rec {
   pname = "awa";
-  version = "0.3.1";
+  version = "0.4.0";
 
   minimalOCamlVersion = "4.10";
 
   src = fetchurl {
     url = "https://github.com/mirage/awa-ssh/releases/download/v${version}/awa-${version}.tbz";
-    hash = "sha256-VejHFn07B/zoEG4LjLaen24ig9kAXtERl/pRo6UZCQk=";
+    hash = "sha256-uATKGr+J18jBx5vErB93Q9+BCR7ezi1Q+ueQGolpybQ=";
   };
 
-  postPatch = ''
-    substituteInPlace lib/dune --replace-warn eqaf.cstruct eqaf-cstruct
-  '';
-
   propagatedBuildInputs = [
     mirage-crypto mirage-crypto-ec mirage-crypto-rng mirage-crypto-pk x509
-    cstruct cstruct-sexp sexplib mtime
+    cstruct mtime
     logs base64 zarith
-    ppx_sexp_conv eqaf-cstruct
+    eqaf
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/awa/mirage.nix b/pkgs/development/ocaml-modules/awa/mirage.nix
index ebf3ad23fc5b..8513e5741048 100644
--- a/pkgs/development/ocaml-modules/awa/mirage.nix
+++ b/pkgs/development/ocaml-modules/awa/mirage.nix
@@ -8,8 +8,6 @@ buildDunePackage {
 
   inherit (awa) version src;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [
     awa cstruct mtime lwt mirage-flow mirage-clock logs
     duration mirage-time
diff --git a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
index 308fcf3ac4c9..9956dacf8885 100644
--- a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
+++ b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
@@ -7,20 +7,19 @@
 , logs
 , fmt
 , bos
-, astring
 , cmdliner
 , alcotest
 }:
 
 buildDunePackage rec {
   pname = "ca-certs-nss";
-  version = "3.101";
+  version = "3.103";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/ca-certs-nss/releases/download/v${version}/ca-certs-nss-${version}.tbz";
-    hash = "sha256-XE3201P5JXWMRLhCwAa6zwMHEwZjg3ORIKii7tmx/hI=";
+    hash = "sha256-ZBwPBUwYuBBuzukgocEHBoqorotLmzHkjUYCmWRqYAw=";
   };
 
   propagatedBuildInputs = [
@@ -33,7 +32,6 @@ buildDunePackage rec {
     logs
     fmt
     bos
-    astring
     cmdliner
   ];
 
diff --git a/pkgs/development/ocaml-modules/ca-certs/default.nix b/pkgs/development/ocaml-modules/ca-certs/default.nix
index 185944f412e6..85539cdc3dd6 100644
--- a/pkgs/development/ocaml-modules/ca-certs/default.nix
+++ b/pkgs/development/ocaml-modules/ca-certs/default.nix
@@ -5,17 +5,15 @@
 
 buildDunePackage rec {
   pname = "ca-certs";
-  version = "0.2.3";
+  version = "1.0.0";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/ca-certs/releases/download/v${version}/ca-certs-${version}.tbz";
-    hash = "sha256-0tjWRX2RXvbXg974Lzvl7C9W+S4gIU9Y7dY8nC/GDpw=";
+    hash = "sha256-hpDyMSNGckeZ8tihtoTsFrYnsCfUFkgDoOK34kYsCnI=";
   };
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [ bos fpath ptime mirage-crypto x509 astring logs ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/chacha/default.nix b/pkgs/development/ocaml-modules/chacha/default.nix
index 28aaad1c46d8..c72ab59e3f7b 100644
--- a/pkgs/development/ocaml-modules/chacha/default.nix
+++ b/pkgs/development/ocaml-modules/chacha/default.nix
@@ -26,9 +26,6 @@ buildDunePackage rec {
     sha256 = "sha256-y7X9toFDrgdv3qmFmUs7K7QS+Gy45rRLulKy48m7uqc=";
   })];
 
-  minimalOCamlVersion = "4.02";
-  duneVersion = "3";
-
   propagatedBuildInputs = [ cstruct mirage-crypto ];
 
   # alcotest isn't available for OCaml < 4.05 due to fmt
@@ -45,5 +42,6 @@ buildDunePackage rec {
     '';
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fufexan ];
+    broken = true; # Not compatible with mirage-crypto ≥ 1.0
   };
 }
diff --git a/pkgs/development/ocaml-modules/conduit/async.nix b/pkgs/development/ocaml-modules/conduit/async.nix
index 76e5cfb09cfa..5d9475dbe0c5 100644
--- a/pkgs/development/ocaml-modules/conduit/async.nix
+++ b/pkgs/development/ocaml-modules/conduit/async.nix
@@ -1,5 +1,5 @@
-{ buildDunePackage, async, async_ssl ? null, ppx_sexp_conv, ppx_here, uri, conduit
-, core, ipaddr, ipaddr-sexp, sexplib
+{ buildDunePackage, async, ppx_sexp_conv, ppx_here, uri, conduit
+, core, ipaddr, ipaddr-sexp, sexplib0
 }:
 
 buildDunePackage {
@@ -13,13 +13,12 @@ buildDunePackage {
 
   propagatedBuildInputs = [
     async
-    async_ssl
     conduit
     uri
     ipaddr
     ipaddr-sexp
     core
-    sexplib
+    sexplib0
   ];
 
   meta = conduit.meta // {
diff --git a/pkgs/development/ocaml-modules/conduit/default.nix b/pkgs/development/ocaml-modules/conduit/default.nix
index f904fda36a14..602e3919cb1f 100644
--- a/pkgs/development/ocaml-modules/conduit/default.nix
+++ b/pkgs/development/ocaml-modules/conduit/default.nix
@@ -1,20 +1,20 @@
 { lib, fetchurl, buildDunePackage
-, ppx_sexp_conv, sexplib, astring, uri
+, ppx_sexp_conv, sexplib0, astring, uri
 , ipaddr, ipaddr-sexp
 }:
 
 buildDunePackage rec {
   pname = "conduit";
-  version = "6.2.3";
+  version = "7.0.0";
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-conduit/releases/download/v${version}/conduit-${version}.tbz";
-    hash = "sha256-OkaEuxSFsfJH1ghN0KNW4QJ+ksLNRns1yr1Zp2RCPnk=";
+    hash = "sha256-Pg7ChIlqldF42NE1eS56Rssk+csK8OqWTQXO4avLEhg=";
   };
 
-  propagatedBuildInputs = [ astring ipaddr ipaddr-sexp sexplib uri ppx_sexp_conv ];
+  propagatedBuildInputs = [ astring ipaddr ipaddr-sexp sexplib0 uri ppx_sexp_conv ];
 
   meta = {
     description = "Network connection establishment library";
diff --git a/pkgs/development/ocaml-modules/conduit/lwt-unix.nix b/pkgs/development/ocaml-modules/conduit/lwt-unix.nix
index 144325e6c2b9..4e614bfd40cb 100644
--- a/pkgs/development/ocaml-modules/conduit/lwt-unix.nix
+++ b/pkgs/development/ocaml-modules/conduit/lwt-unix.nix
@@ -1,6 +1,6 @@
 { buildDunePackage
 , conduit-lwt, ppx_sexp_conv, lwt, uri, ipaddr, ipaddr-sexp, ca-certs, logs
-, lwt_ssl, tls, lwt_log, ssl
+, lwt_ssl, lwt_log, ssl
 }:
 
 buildDunePackage {
@@ -15,7 +15,6 @@ buildDunePackage {
     uri
     ipaddr
     ipaddr-sexp
-    tls
     ca-certs
     logs
     lwt_ssl
diff --git a/pkgs/development/ocaml-modules/conduit/lwt.nix b/pkgs/development/ocaml-modules/conduit/lwt.nix
index bc64a7869e57..a81114ec4f77 100644
--- a/pkgs/development/ocaml-modules/conduit/lwt.nix
+++ b/pkgs/development/ocaml-modules/conduit/lwt.nix
@@ -1,4 +1,4 @@
-{ buildDunePackage, ppx_sexp_conv, conduit, lwt, sexplib }:
+{ buildDunePackage, ppx_sexp_conv, conduit, lwt, sexplib0 }:
 
 buildDunePackage {
   pname = "conduit-lwt";
@@ -6,7 +6,7 @@ buildDunePackage {
 
   buildInputs = [ ppx_sexp_conv ];
 
-  propagatedBuildInputs = [ conduit lwt sexplib ];
+  propagatedBuildInputs = [ conduit lwt sexplib0 ];
 
   meta = conduit.meta // {
     description = "Network connection establishment library for Lwt";
diff --git a/pkgs/development/ocaml-modules/conduit/mirage.nix b/pkgs/development/ocaml-modules/conduit/mirage.nix
index c4a7b304a6e8..02bb1e6649f4 100644
--- a/pkgs/development/ocaml-modules/conduit/mirage.nix
+++ b/pkgs/development/ocaml-modules/conduit/mirage.nix
@@ -1,6 +1,6 @@
 { buildDunePackage, conduit-lwt
-, ppx_sexp_conv, sexplib, uri, cstruct, mirage-flow
-, mirage-flow-combinators, mirage-random, mirage-time, mirage-clock
+, ppx_sexp_conv, sexplib0, uri, cstruct, mirage-flow
+, mirage-flow-combinators, mirage-crypto-rng-mirage, mirage-time, mirage-clock
 , dns-client-mirage, vchan, xenstore, tls, tls-mirage, ipaddr, ipaddr-sexp
 , tcpip, ca-certs-nss
 }:
@@ -13,8 +13,8 @@ buildDunePackage {
   nativeBuildInputs = [ ppx_sexp_conv ];
 
   propagatedBuildInputs = [
-    sexplib uri cstruct mirage-clock mirage-flow
-    mirage-flow-combinators mirage-random mirage-time
+    sexplib0 uri cstruct mirage-clock mirage-flow
+    mirage-flow-combinators mirage-crypto-rng-mirage mirage-time
     dns-client-mirage conduit-lwt vchan xenstore tls tls-mirage
     ipaddr ipaddr-sexp tcpip ca-certs-nss
   ];
diff --git a/pkgs/development/ocaml-modules/dns/certify.nix b/pkgs/development/ocaml-modules/dns/certify.nix
index 3260e139fbbb..fff97dafed32 100644
--- a/pkgs/development/ocaml-modules/dns/certify.nix
+++ b/pkgs/development/ocaml-modules/dns/certify.nix
@@ -1,6 +1,6 @@
 { buildDunePackage, dns, dns-tsig, dns-mirage, randomconv, x509
-, mirage-random, mirage-time, mirage-clock
-, logs, mirage-crypto-pk, mirage-crypto-rng, mirage-crypto-ec, lwt
+, mirage-time, mirage-clock
+, logs, mirage-crypto-pk, mirage-crypto-rng-mirage, mirage-crypto-ec, lwt
 , tcpip
 }:
 
@@ -8,7 +8,6 @@ buildDunePackage {
   pname = "dns-certify";
 
   inherit (dns) version src;
-  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
@@ -16,12 +15,11 @@ buildDunePackage {
     dns-mirage
     randomconv
     x509
-    mirage-random
     mirage-time
     mirage-clock
     logs
     mirage-crypto-pk
-    mirage-crypto-rng
+    mirage-crypto-rng-mirage
     mirage-crypto-ec
     lwt
     tcpip
diff --git a/pkgs/development/ocaml-modules/dns/cli.nix b/pkgs/development/ocaml-modules/dns/cli.nix
index 8c1ff57bc9b3..e08a29756a2f 100644
--- a/pkgs/development/ocaml-modules/dns/cli.nix
+++ b/pkgs/development/ocaml-modules/dns/cli.nix
@@ -1,6 +1,6 @@
 { buildDunePackage, dns, dns-tsig, dns-client-lwt, dns-server, dns-certify, dnssec
 , bos, cmdliner, fpath, x509, mirage-crypto, mirage-crypto-pk
-, mirage-crypto-rng, hex, ptime, mtime, logs, fmt, ipaddr, lwt
+, mirage-crypto-rng, ohex, ptime, mtime, logs, fmt, ipaddr, lwt
 , randomconv, alcotest
 }:
 
@@ -10,7 +10,6 @@ buildDunePackage {
   minimalOCamlVersion = "4.08";
 
   inherit (dns) version src;
-  duneVersion = "3";
 
   # no need to propagate as this is primarily
   # an executable package
@@ -28,7 +27,7 @@ buildDunePackage {
     mirage-crypto
     mirage-crypto-pk
     mirage-crypto-rng
-    hex
+    ohex
     ptime
     mtime
     logs
diff --git a/pkgs/development/ocaml-modules/dns/client-lwt.nix b/pkgs/development/ocaml-modules/dns/client-lwt.nix
index 107e574f5925..3c9c126e1d1b 100644
--- a/pkgs/development/ocaml-modules/dns/client-lwt.nix
+++ b/pkgs/development/ocaml-modules/dns/client-lwt.nix
@@ -1,5 +1,5 @@
 { buildDunePackage, dns, dns-client, lwt
-, mirage-crypto-rng, mtime
+, mirage-crypto-rng-lwt, mtime
 , ipaddr, alcotest
 , ca-certs
 , happy-eyeballs
@@ -21,7 +21,7 @@ buildDunePackage {
     happy-eyeballs-lwt
     tls-lwt
     mtime
-    mirage-crypto-rng
+    mirage-crypto-rng-lwt
   ];
   checkInputs = [ alcotest ];
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/dns/client-mirage.nix b/pkgs/development/ocaml-modules/dns/client-mirage.nix
index c400a7145cdb..f9159df2f940 100644
--- a/pkgs/development/ocaml-modules/dns/client-mirage.nix
+++ b/pkgs/development/ocaml-modules/dns/client-mirage.nix
@@ -1,5 +1,5 @@
 { buildDunePackage, dns, dns-client, lwt, mirage-clock, mirage-time
-, mirage-random
+, mirage-crypto-rng-mirage
 , domain-name, ipaddr
 , ca-certs-nss
 , happy-eyeballs
@@ -17,7 +17,7 @@ buildDunePackage {
     domain-name
     ipaddr
     lwt
-    mirage-random
+    mirage-crypto-rng-mirage
     mirage-time
     mirage-clock
     ca-certs-nss
diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
index dd5a5d786dc3..00ee104ad209 100644
--- a/pkgs/development/ocaml-modules/dns/default.nix
+++ b/pkgs/development/ocaml-modules/dns/default.nix
@@ -2,7 +2,6 @@
 , buildDunePackage
 , fetchurl
 , alcotest
-, cstruct
 , domain-name
 , duration
 , gmap
@@ -13,20 +12,21 @@
 , ptime
 , fmt
 , base64
+, ohex
 }:
 
 buildDunePackage rec {
   pname = "dns";
-  version = "8.0.0";
+  version = "9.0.0";
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-dns/releases/download/v${version}/dns-${version}.tbz";
-    hash = "sha256-CIIGG8W/p1FasmyEyoBiMjrFkxs/iuKVJ5SwySfYhU4=";
+    hash = "sha256-HvXwTLVKw0wHV+xftL/z+yNA6UjxUTSdo/cC+s3qy/Y=";
   };
 
-  propagatedBuildInputs = [ fmt logs ptime domain-name gmap cstruct ipaddr lru duration metrics base64 ];
+  propagatedBuildInputs = [ fmt logs ptime domain-name gmap ipaddr lru duration metrics base64 ohex ];
 
   doCheck = true;
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/dns/dnssec.nix b/pkgs/development/ocaml-modules/dns/dnssec.nix
index de2a76052384..16a5f3449041 100644
--- a/pkgs/development/ocaml-modules/dns/dnssec.nix
+++ b/pkgs/development/ocaml-modules/dns/dnssec.nix
@@ -1,5 +1,4 @@
 { buildDunePackage
-, cstruct
 , dns
 , mirage-crypto
 , mirage-crypto-pk
@@ -14,10 +13,8 @@ buildDunePackage {
   pname = "dnssec";
 
   inherit (dns) version src;
-  duneVersion = "3";
 
   propagatedBuildInputs = [
-    cstruct
     dns
     mirage-crypto
     mirage-crypto-pk
diff --git a/pkgs/development/ocaml-modules/dns/mirage.nix b/pkgs/development/ocaml-modules/dns/mirage.nix
index aba32efe5245..2040a56a6766 100644
--- a/pkgs/development/ocaml-modules/dns/mirage.nix
+++ b/pkgs/development/ocaml-modules/dns/mirage.nix
@@ -4,7 +4,6 @@ buildDunePackage {
   pname = "dns-mirage";
 
   inherit (dns) version src;
-  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
diff --git a/pkgs/development/ocaml-modules/dns/resolver.nix b/pkgs/development/ocaml-modules/dns/resolver.nix
index dd46a1534ed3..04611a738d74 100644
--- a/pkgs/development/ocaml-modules/dns/resolver.nix
+++ b/pkgs/development/ocaml-modules/dns/resolver.nix
@@ -20,7 +20,6 @@ buildDunePackage {
   pname = "dns-resolver";
 
   inherit (dns) version src;
-  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
diff --git a/pkgs/development/ocaml-modules/dns/server.nix b/pkgs/development/ocaml-modules/dns/server.nix
index 049cf507e3ac..09019bf655aa 100644
--- a/pkgs/development/ocaml-modules/dns/server.nix
+++ b/pkgs/development/ocaml-modules/dns/server.nix
@@ -17,7 +17,6 @@ buildDunePackage {
   pname = "dns-server";
 
   inherit (dns) version src;
-  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
diff --git a/pkgs/development/ocaml-modules/dns/stub.nix b/pkgs/development/ocaml-modules/dns/stub.nix
index 343f4925b18f..23ad5539c586 100644
--- a/pkgs/development/ocaml-modules/dns/stub.nix
+++ b/pkgs/development/ocaml-modules/dns/stub.nix
@@ -1,13 +1,12 @@
 { buildDunePackage, dns, dns-client-mirage, dns-mirage, dns-resolver, dns-tsig
 , dns-server, duration, randomconv, lwt, mirage-time, mirage-clock
-, mirage-random, tcpip, metrics
+, mirage-crypto-rng-mirage, tcpip, metrics
 }:
 
 buildDunePackage {
   pname = "dns-stub";
 
   inherit (dns) version src;
-  duneVersion = "3";
 
   propagatedBuildInputs = [
     dns
@@ -21,7 +20,7 @@ buildDunePackage {
     lwt
     mirage-time
     mirage-clock
-    mirage-random
+    mirage-crypto-rng-mirage
     tcpip
     metrics
   ];
diff --git a/pkgs/development/ocaml-modules/dns/tsig.nix b/pkgs/development/ocaml-modules/dns/tsig.nix
index 3ecc90d39853..2d967301d25a 100644
--- a/pkgs/development/ocaml-modules/dns/tsig.nix
+++ b/pkgs/development/ocaml-modules/dns/tsig.nix
@@ -1,13 +1,12 @@
-{ buildDunePackage, dns, mirage-crypto, base64, alcotest }:
+{ buildDunePackage, dns, digestif, base64, alcotest }:
 
 buildDunePackage {
   pname = "dns-tsig";
 
   inherit (dns) version src;
-  duneVersion = "3";
 
   propagatedBuildInputs = [
-    mirage-crypto
+    digestif
     dns
     base64
   ];
diff --git a/pkgs/development/ocaml-modules/erm_xmpp/default.nix b/pkgs/development/ocaml-modules/erm_xmpp/default.nix
index 452499aa401f..d60c4684b3d9 100644
--- a/pkgs/development/ocaml-modules/erm_xmpp/default.nix
+++ b/pkgs/development/ocaml-modules/erm_xmpp/default.nix
@@ -1,21 +1,21 @@
 { stdenv, lib, fetchFromGitHub, ocaml, findlib, camlp4, ocamlbuild
-, erm_xml, mirage-crypto, mirage-crypto-rng, base64
+, erm_xml, mirage-crypto, mirage-crypto-rng, base64, digestif
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.3+20220404";
+  version = "0.3+20241009";
   pname = "ocaml${ocaml.version}-erm_xmpp";
 
   src = fetchFromGitHub {
     owner  = "hannesm";
     repo   = "xmpp";
-    rev    = "e54d54e142ac9770c37e144693473692bf473530";
-    sha256 = "sha256-Ize8Em4LI54Cy1Xuzr9BjQGV7JMr3W6KI1YzI8G1q/U=";
+    rev    = "54418f77abf47b175e9c1b68a4f745a12b640d6a";
+    sha256 = "sha256-AbzZjNkW1VH/FOnzNruvelZeo3IYg/Usr3enQEknTQs=";
   };
 
   nativeBuildInputs = [ ocaml findlib ocamlbuild camlp4 ];
   buildInputs = [ camlp4 ];
-  propagatedBuildInputs = [ erm_xml mirage-crypto mirage-crypto-rng base64 ];
+  propagatedBuildInputs = [ erm_xml mirage-crypto mirage-crypto-rng base64 digestif ];
 
   strictDeps = true;
 
diff --git a/pkgs/development/ocaml-modules/git/default.nix b/pkgs/development/ocaml-modules/git/default.nix
index 29d7b492c837..40be36100b65 100644
--- a/pkgs/development/ocaml-modules/git/default.nix
+++ b/pkgs/development/ocaml-modules/git/default.nix
@@ -2,19 +2,19 @@
 , alcotest, mirage-crypto-rng, git-binary
 , angstrom, astring, cstruct, decompress, digestif, encore, fmt, checkseum
 , ke, logs, lwt, ocamlgraph, uri, rresult, base64, hxd
-, result, bigstringaf, optint, mirage-flow, domain-name, emile
+, bigstringaf, optint, mirage-flow, domain-name, emile
 , mimic, carton, carton-lwt, carton-git, ipaddr, psq, crowbar, alcotest-lwt, cmdliner
 }:
 
 buildDunePackage rec {
   pname = "git";
-  version = "3.16.1";
+  version = "3.17.0";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-git/releases/download/${version}/git-${version}.tbz";
-    hash = "sha256-wDW9zM2eTS9IxtnNxl5h/BCDjs8dim8qN2riCoqSSAM=";
+    hash = "sha256-7yANBBLtGlOFJdBQEpiJDguJPgIFKAlNajrhI1n9AmU=";
   };
 
   buildInputs = [
@@ -22,7 +22,7 @@ buildDunePackage rec {
   ];
   propagatedBuildInputs = [
     angstrom astring checkseum cstruct decompress digestif encore fmt
-    ke logs lwt ocamlgraph uri rresult result bigstringaf optint mirage-flow
+    ke logs lwt ocamlgraph uri rresult bigstringaf optint mirage-flow
     domain-name emile mimic carton carton-lwt carton-git ipaddr psq hxd
   ];
   nativeCheckInputs = [
diff --git a/pkgs/development/ocaml-modules/git/paf.nix b/pkgs/development/ocaml-modules/git/paf.nix
index 09e64bb064a3..b4b3c499bd26 100644
--- a/pkgs/development/ocaml-modules/git/paf.nix
+++ b/pkgs/development/ocaml-modules/git/paf.nix
@@ -9,7 +9,6 @@
 , lwt
 , mirage-clock
 , mirage-time
-, result
 , rresult
 , tls
 , uri
@@ -34,7 +33,6 @@ buildDunePackage {
     ca-certs-nss
     fmt
     lwt
-    result
     rresult
     ipaddr
     logs
diff --git a/pkgs/development/ocaml-modules/git/unix.nix b/pkgs/development/ocaml-modules/git/unix.nix
index adad5dc0792e..9423f23b5101 100644
--- a/pkgs/development/ocaml-modules/git/unix.nix
+++ b/pkgs/development/ocaml-modules/git/unix.nix
@@ -1,12 +1,12 @@
 { buildDunePackage, git
-, rresult, result, bigstringaf
+, rresult, bigstringaf
 , fmt, bos, fpath, uri, digestif, logs, lwt
-, mirage-clock, mirage-clock-unix, astring, awa, cmdliner
+, mirage-clock, mirage-clock-unix, astring, cmdliner
 , decompress, domain-name, ipaddr, mtime
-, tcpip, awa-mirage, mirage-flow, mirage-unix
+, tcpip, mirage-flow, mirage-unix
 , alcotest, alcotest-lwt, base64, cstruct
 , ke, mirage-crypto-rng, git-binary
-, ptime, mimic, ca-certs-nss, tls, tls-mirage
+, mimic, tls
 , cacert, happy-eyeballs-lwt, git-mirage
 }:
 
@@ -17,19 +17,17 @@ buildDunePackage {
   minimalOCamlVersion = "4.08";
 
   buildInputs = [
-    awa
-    awa-mirage
     cmdliner
     mirage-clock
     tcpip
   ];
   propagatedBuildInputs = [
-    rresult result bigstringaf
+    rresult bigstringaf
     fmt bos fpath digestif logs lwt
     astring decompress
     domain-name ipaddr mirage-flow mirage-unix
-    cstruct ptime mimic ca-certs-nss
-    tls tls-mirage git happy-eyeballs-lwt
+    cstruct mimic
+    tls git happy-eyeballs-lwt
     git-mirage mirage-clock-unix
   ];
   checkInputs = [
diff --git a/pkgs/development/ocaml-modules/hkdf/default.nix b/pkgs/development/ocaml-modules/hkdf/default.nix
index 3df9ad5307c0..9faa6d02b897 100644
--- a/pkgs/development/ocaml-modules/hkdf/default.nix
+++ b/pkgs/development/ocaml-modules/hkdf/default.nix
@@ -1,19 +1,18 @@
-{ lib, buildDunePackage, fetchurl, cstruct, mirage-crypto, alcotest }:
+{ lib, buildDunePackage, fetchurl, digestif, alcotest, ohex }:
 
 buildDunePackage rec {
   pname = "hkdf";
-  version = "1.0.4";
+  version = "2.0.0";
 
   minimalOCamlVersion = "4.08";
-  duneVersion = "3";
 
   src = fetchurl {
-    url = "https://github.com/hannesm/ocaml-${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
-    hash = "sha256-uSbW2krEWquZlzXdK7/R91ETFnENeRr6NhAGtv42/Vs=";
+    url = "https://github.com/hannesm/ocaml-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+    hash = "sha256-VLBxJ5viTTn1nK0QNIAGq/8961x0/RGHZN/C/7ITWNM=";
   };
 
-  propagatedBuildInputs = [ cstruct mirage-crypto ];
-  checkInputs = [ alcotest ];
+  propagatedBuildInputs = [ digestif ];
+  checkInputs = [ alcotest ohex ];
   doCheck = true;
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/http-mirage-client/default.nix b/pkgs/development/ocaml-modules/http-mirage-client/default.nix
index 84b27dc69ff1..fa089d11767a 100644
--- a/pkgs/development/ocaml-modules/http-mirage-client/default.nix
+++ b/pkgs/development/ocaml-modules/http-mirage-client/default.nix
@@ -16,13 +16,13 @@
 
 buildDunePackage rec {
   pname = "http-mirage-client";
-  version = "0.0.6";
+  version = "0.0.7";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/roburio/http-mirage-client/releases/download/v${version}/http-mirage-client-${version}.tbz";
-    hash = "sha256-rtl76NJRYwSRNgN57v0KwUlcDsGQ2MR+y5ZDVf4Otjs=";
+    hash = "sha256-GKPJKVtHEbt8L922y/G1oewqGVBO4f313XadzImMtFM=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/letsencrypt/app.nix b/pkgs/development/ocaml-modules/letsencrypt/app.nix
index c3807a04061a..2f43c8c5b788 100644
--- a/pkgs/development/ocaml-modules/letsencrypt/app.nix
+++ b/pkgs/development/ocaml-modules/letsencrypt/app.nix
@@ -11,12 +11,10 @@
 , bos
 , fpath
 , randomconv
-, cstruct
 }:
 
 buildDunePackage {
   pname = "letsencrypt-app";
-  duneVersion = "3";
   minimalOCamlVersion = "4.08";
 
   inherit (letsencrypt)
@@ -37,7 +35,6 @@ buildDunePackage {
     bos
     fpath
     randomconv
-    cstruct
   ];
 
   meta = letsencrypt.meta // {
diff --git a/pkgs/development/ocaml-modules/letsencrypt/default.nix b/pkgs/development/ocaml-modules/letsencrypt/default.nix
index a5e0c8a6ffd2..fc4ccaaf00bd 100644
--- a/pkgs/development/ocaml-modules/letsencrypt/default.nix
+++ b/pkgs/development/ocaml-modules/letsencrypt/default.nix
@@ -1,9 +1,9 @@
 { buildDunePackage
 , lib
 , fetchurl
-, asn1-combinators
 , uri
 , base64
+, digestif
 , logs
 , fmt
 , lwt
@@ -12,23 +12,21 @@
 , mirage-crypto-pk
 , x509
 , yojson
-, ounit
+, ounit2
 , ptime
 , domain-name
-, cstruct
 }:
 
 buildDunePackage rec {
   pname = "letsencrypt";
-  version = "0.5.1";
+  version = "1.0.0";
 
   src = fetchurl {
     url = "https://github.com/mmaker/ocaml-letsencrypt/releases/download/v${version}/letsencrypt-${version}.tbz";
-    hash = "sha256-uQOHpdyPg5kms+negxpQMxfhow6auZ0ipt5ksoXYo1w=";
+    hash = "sha256-koNG19aoLY28Hb7GyuPuJUyrCAE59n2vjbH4z0ykGvA=";
   };
 
   minimalOCamlVersion = "4.08";
-  duneVersion = "3";
 
   buildInputs = [
     fmt
@@ -41,17 +39,16 @@ buildDunePackage rec {
     yojson
     lwt
     base64
+    digestif
     mirage-crypto
     mirage-crypto-ec
     mirage-crypto-pk
-    asn1-combinators
     x509
     uri
-    cstruct
   ];
 
   doCheck = true;
-  checkInputs = [ ounit ];
+  checkInputs = [ ounit2 ];
 
   meta = {
     description = "ACME implementation in OCaml";
diff --git a/pkgs/development/ocaml-modules/letsencrypt/dns.nix b/pkgs/development/ocaml-modules/letsencrypt/dns.nix
index 26802cf0cb34..c263b6c12806 100644
--- a/pkgs/development/ocaml-modules/letsencrypt/dns.nix
+++ b/pkgs/development/ocaml-modules/letsencrypt/dns.nix
@@ -10,7 +10,6 @@
 
 buildDunePackage {
   pname = "letsencrypt-dns";
-  duneVersion = "3";
   minimalOCamlVersion = "4.08";
 
   inherit (letsencrypt)
diff --git a/pkgs/development/ocaml-modules/letsencrypt/mirage.nix b/pkgs/development/ocaml-modules/letsencrypt/mirage.nix
index f43ab9812c7e..038e75932da0 100644
--- a/pkgs/development/ocaml-modules/letsencrypt/mirage.nix
+++ b/pkgs/development/ocaml-modules/letsencrypt/mirage.nix
@@ -10,8 +10,6 @@ buildDunePackage {
 
   inherit (letsencrypt) version src;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [ emile http-mirage-client letsencrypt paf ];
 
   meta = letsencrypt.meta // {
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/default.nix b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
index 7057d8980652..154c740bf001 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
@@ -1,23 +1,22 @@
-{ lib, fetchurl, buildDunePackage, ounit2, dune-configurator, eqaf-cstruct, pkg-config
+{ lib, fetchurl, buildDunePackage, ohex, ounit2, dune-configurator, eqaf-cstruct
 , withFreestanding ? false
 , ocaml-freestanding
 }:
 
 buildDunePackage rec {
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.13";
 
   pname = "mirage-crypto";
-  version = "0.11.3";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-crypto/releases/download/v${version}/mirage-crypto-${version}.tbz";
-    sha256 = "sha256-v7Uw+hac2QXrx+JEnzQHz71nAjrAspG4tvShQ3pdlbE=";
+    hash = "sha256-xxiXZ6fq1UkjyrAg85zQw0r31LBId2k52U8Cir9TY1M=";
   };
 
   doCheck = true;
-  checkInputs = [ ounit2 ];
+  checkInputs = [ ohex ounit2 ];
 
-  nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator  ];
   propagatedBuildInputs = [
     eqaf-cstruct
@@ -25,11 +24,6 @@ buildDunePackage rec {
     ocaml-freestanding
   ];
 
-  # Compatibility with eqaf 0.10
-  postPatch = ''
-    substituteInPlace src/dune --replace-warn eqaf.cstruct eqaf-cstruct
-  '';
-
   meta = with lib; {
     homepage = "https://github.com/mirage/mirage-crypto";
     description = "Simple symmetric cryptography for the modern age";
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/ec.nix b/pkgs/development/ocaml-modules/mirage-crypto/ec.nix
index f1312f58146d..4fa3d2389f7b 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/ec.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/ec.nix
@@ -3,12 +3,12 @@
 , mirage-crypto
 , dune-configurator
 , pkg-config
-, cstruct
 , mirage-crypto-rng
 , mirage-crypto-pk
-, hex
 , alcotest
 , asn1-combinators
+, ohex
+, ounit2
 , ppx_deriving_yojson
 , ppx_deriving
 , yojson
@@ -23,14 +23,11 @@ buildDunePackage rec {
     src
     version;
 
-  duneVersion = "3";
-
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     dune-configurator
   ];
   propagatedBuildInputs = [
-    cstruct
     mirage-crypto
     mirage-crypto-rng
   ] ++ lib.optionals withFreestanding [
@@ -41,9 +38,10 @@ buildDunePackage rec {
 
   doCheck = true;
   checkInputs = [
-    hex
     alcotest
     asn1-combinators
+    ohex
+    ounit2
     ppx_deriving_yojson
     ppx_deriving
     yojson
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/pk.nix b/pkgs/development/ocaml-modules/mirage-crypto/pk.nix
index 11f09dfd5161..3b647e90b37b 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/pk.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/pk.nix
@@ -1,21 +1,17 @@
-{ buildDunePackage, ounit2, randomconv, mirage-crypto, mirage-crypto-rng
-, cstruct, sexplib0, zarith, eqaf-cstruct, gmp }:
+{ buildDunePackage, ohex, ounit2, randomconv, mirage-crypto, mirage-crypto-rng
+, sexplib0, zarith, gmp }:
 
 buildDunePackage rec {
   pname = "mirage-crypto-pk";
 
   inherit (mirage-crypto) version src;
 
-  postPatch = ''
-    substituteInPlace pk/dune --replace-warn eqaf.cstruct eqaf-cstruct
-  '';
-
   buildInputs = [ gmp ];
-  propagatedBuildInputs = [ cstruct mirage-crypto mirage-crypto-rng
-                            zarith eqaf-cstruct sexplib0 ];
+  propagatedBuildInputs = [ mirage-crypto mirage-crypto-rng
+                            zarith sexplib0 ];
 
   doCheck = true;
-  checkInputs = [ ounit2 randomconv ];
+  checkInputs = [ ohex ounit2 randomconv ];
 
   meta = mirage-crypto.meta // {
     description = "Simple public-key cryptography for the modern age";
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix
index 3e0cde29c52d..78c64d981297 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix
@@ -1,18 +1,18 @@
-{ buildDunePackage, mirage-crypto-rng, duration, cstruct, mirage-runtime
+{ buildDunePackage, mirage-crypto-rng, duration, mirage-runtime
 , mirage-time, mirage-clock, mirage-unix, mirage-time-unix, mirage-clock-unix
 , logs, lwt
+, ohex
 }:
 
 buildDunePackage rec {
   pname = "mirage-crypto-rng-mirage";
 
   inherit (mirage-crypto-rng) version src;
-  duneVersion = "3";
 
   doCheck = true;
-  checkInputs = [ mirage-unix mirage-clock-unix mirage-time-unix ];
+  checkInputs = [ mirage-unix mirage-clock-unix mirage-time-unix ohex ];
 
-  propagatedBuildInputs = [ duration cstruct mirage-crypto-rng mirage-runtime
+  propagatedBuildInputs = [ duration mirage-crypto-rng mirage-runtime
                             mirage-time mirage-clock logs lwt ];
 
   meta = mirage-crypto-rng.meta // {
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
index 79ff29a05de4..b1c4be4a6234 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
@@ -1,5 +1,5 @@
-{ buildDunePackage, mirage-crypto, ounit2, randomconv, dune-configurator
-, cstruct, duration, logs }:
+{ buildDunePackage, mirage-crypto, ohex, ounit2, randomconv, dune-configurator
+, digestif, duration, logs }:
 
 buildDunePackage rec {
   pname = "mirage-crypto-rng";
@@ -7,12 +7,10 @@ buildDunePackage rec {
   inherit (mirage-crypto) version src;
 
   doCheck = true;
-  checkInputs = [ ounit2 randomconv ];
+  checkInputs = [ ohex ounit2 randomconv ];
 
   buildInputs = [ dune-configurator ];
-  propagatedBuildInputs = [ cstruct mirage-crypto duration logs ];
-
-  strictDeps = true;
+  propagatedBuildInputs = [ digestif mirage-crypto duration logs ];
 
   meta = mirage-crypto.meta // {
     description = "Cryptographically secure PRNG";
diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
index 8e9a3e1049e1..758d27e45f1c 100644
--- a/pkgs/development/ocaml-modules/mrmime/default.nix
+++ b/pkgs/development/ocaml-modules/mrmime/default.nix
@@ -57,7 +57,8 @@ buildDunePackage rec {
     jsonm
     mirage-crypto-rng
   ];
-  doCheck = true;
+  # Checks are not compatible with mirage-crypto-rng ≥ 1.0
+  doCheck = false;
 
   meta = {
     description = "Parser and generator of mail in OCaml";
diff --git a/pkgs/development/ocaml-modules/opium/default.nix b/pkgs/development/ocaml-modules/opium/default.nix
index b11ab3a8ec95..ceae3c4867cf 100644
--- a/pkgs/development/ocaml-modules/opium/default.nix
+++ b/pkgs/development/ocaml-modules/opium/default.nix
@@ -23,7 +23,6 @@
 buildDunePackage rec {
   pname = "opium";
   minimalOCamlVersion = "4.08";
-  duneVersion = "3";
 
   inherit (rock) src version;
 
@@ -57,5 +56,6 @@ buildDunePackage rec {
     homepage = "https://github.com/rgrinberg/opium";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.pmahoney ];
+    broken = true; # Not compatible with mirage-crypto ≥ 1.0
   };
 }
diff --git a/pkgs/development/ocaml-modules/otr/default.nix b/pkgs/development/ocaml-modules/otr/default.nix
index 108f4b79d782..033e4a2127e5 100644
--- a/pkgs/development/ocaml-modules/otr/default.nix
+++ b/pkgs/development/ocaml-modules/otr/default.nix
@@ -13,8 +13,6 @@ buildDunePackage rec {
     hash = "sha256:0dssc7p6s7z53n0mddyipjghzr8ld8bb7alaxqrx9gdpspwab1gq";
   };
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [ cstruct sexplib0 mirage-crypto mirage-crypto-pk
                             astring base64 ];
 
@@ -25,5 +23,6 @@ buildDunePackage rec {
     description = "Off-the-record messaging protocol, purely in OCaml";
     license = licenses.bsd2;
     maintainers = with maintainers; [ sternenseemann ];
+    broken = true; # Not compatible with mirage-crypto ≥ 1.0
   };
 }
diff --git a/pkgs/development/ocaml-modules/paf/default.nix b/pkgs/development/ocaml-modules/paf/default.nix
index 0c25da1453ab..7ac80079933a 100644
--- a/pkgs/development/ocaml-modules/paf/default.nix
+++ b/pkgs/development/ocaml-modules/paf/default.nix
@@ -24,11 +24,11 @@
 
 buildDunePackage rec {
   pname = "paf";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchurl {
     url = "https://github.com/dinosaure/paf-le-chien/releases/download/${version}/paf-${version}.tbz";
-    hash = "sha256-uvNezux0V4mwbxU07zCfCYXOgCYKPxshOKiiAjLef9k=";
+    hash = "sha256-w2lGs+DYY08BUKumWFxPFTLQKvdRPu7H1FdQOIjDQyE=";
   };
 
   minimalOCamlVersion = "4.08";
diff --git a/pkgs/development/ocaml-modules/pbkdf/default.nix b/pkgs/development/ocaml-modules/pbkdf/default.nix
index d6b9bdb7e758..27b269b369e8 100644
--- a/pkgs/development/ocaml-modules/pbkdf/default.nix
+++ b/pkgs/development/ocaml-modules/pbkdf/default.nix
@@ -1,25 +1,24 @@
 { lib
 , buildDunePackage
 , fetchzip
-, cstruct
+, digestif
 , mirage-crypto
 , alcotest
+, ohex
 }:
 
 buildDunePackage rec {
   pname = "pbkdf";
-  version = "1.2.0";
-
-  duneVersion = "3";
+  version = "2.0.0";
 
   src = fetchzip {
     url = "https://github.com/abeaumont/ocaml-pbkdf/archive/${version}.tar.gz";
-    sha256 = "sha256-dGi4Vw+7VBpK/NpJ6zdpogm+E6G/oJovXCksJBSmqjI=";
+    hash = "sha256-D2dXpf1D/wsJrcajU3If37tuLYjahoA/+QoXZKr1vQs=";
   };
 
   minimalOCamlVersion = "4.08";
-  propagatedBuildInputs = [ cstruct mirage-crypto ];
-  checkInputs = [ alcotest ];
+  propagatedBuildInputs = [ digestif mirage-crypto ];
+  checkInputs = [ alcotest ohex ];
   doCheck = true;
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/randomconv/default.nix b/pkgs/development/ocaml-modules/randomconv/default.nix
index 45f52ba5bded..e3e7f8ceb99d 100644
--- a/pkgs/development/ocaml-modules/randomconv/default.nix
+++ b/pkgs/development/ocaml-modules/randomconv/default.nix
@@ -1,18 +1,16 @@
-{ lib, buildDunePackage, fetchurl, cstruct }:
+{ lib, buildDunePackage, fetchurl }:
 
 buildDunePackage rec {
   pname = "randomconv";
-  version = "0.1.3";
+  version = "0.2.0";
 
-  duneVersion = "3";
+  minimalOCamlVersion = "4.08";
 
   src = fetchurl {
-    url = "https://github.com/hannesm/randomconv/releases/download/v${version}/randomconv-v${version}.tbz";
-    sha256 = "1iv3r0s5kqxs893b0d55f0r62k777haiahfkkvvfbqwgqsm6la4v";
+    url = "https://github.com/hannesm/randomconv/releases/download/v${version}/randomconv-${version}.tbz";
+    hash = "sha256-sxce3wfjQaRGj5L/wh4qiGO4LtXDb3R3zJja8F1bY+o=";
   };
 
-  propagatedBuildInputs = [ cstruct ];
-
   meta = {
     homepage = "https://github.com/hannesm/randomconv";
     description = "Convert from random bytes to random native numbers";
diff --git a/pkgs/development/ocaml-modules/riot/default.nix b/pkgs/development/ocaml-modules/riot/default.nix
index a5c37a292930..7b5008d9b1b0 100644
--- a/pkgs/development/ocaml-modules/riot/default.nix
+++ b/pkgs/development/ocaml-modules/riot/default.nix
@@ -47,5 +47,6 @@ buildDunePackage rec {
     changelog = "https://github.com/leostera/riot/blob/${version}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = [ ];
+    broken = true; # Not compatible with mirage-crypto ≥ 1.0
   };
 }
diff --git a/pkgs/development/ocaml-modules/tcpip/default.nix b/pkgs/development/ocaml-modules/tcpip/default.nix
index 45702c493fea..9920f8f8576b 100644
--- a/pkgs/development/ocaml-modules/tcpip/default.nix
+++ b/pkgs/development/ocaml-modules/tcpip/default.nix
@@ -1,7 +1,7 @@
 { lib, buildDunePackage, fetchurl
 , pkg-config
 , cstruct, cstruct-lwt, mirage-net, mirage-clock
-, mirage-random, mirage-time
+, mirage-crypto-rng-mirage, mirage-time
 , macaddr, macaddr-cstruct, fmt
 , lwt, lwt-dllist, logs, duration, randomconv, ethernet
 , alcotest, mirage-flow, mirage-vnetif, pcap-format
@@ -13,11 +13,11 @@
 
 buildDunePackage rec {
   pname = "tcpip";
-  version = "8.1.0";
+  version = "8.2.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
-    hash = "sha256-hrpdkvkHi93GUxL2O19M40/SVw12VDOyOiJquE11qcA=";
+    hash = "sha256-kW5oirqJdnbERNuBKfSWOtc5+NG+Yx2eAJxiKLS31u0=";
   };
 
   nativeBuildInputs = [
@@ -29,7 +29,7 @@ buildDunePackage rec {
     cstruct-lwt
     mirage-net
     mirage-clock
-    mirage-random
+    mirage-crypto-rng-mirage
     mirage-time
     ipaddr-cstruct
     macaddr
diff --git a/pkgs/development/ocaml-modules/tls/async.nix b/pkgs/development/ocaml-modules/tls/async.nix
index 338658cabbdb..ef4f72ec15a9 100644
--- a/pkgs/development/ocaml-modules/tls/async.nix
+++ b/pkgs/development/ocaml-modules/tls/async.nix
@@ -1,4 +1,4 @@
-{ buildDunePackage, tls, async, cstruct-async, core, cstruct, mirage-crypto-rng-async }:
+{ buildDunePackage, tls, async, cstruct-async, core, mirage-crypto-rng-async }:
 
 buildDunePackage rec {
   pname = "tls-async";
@@ -12,7 +12,6 @@ buildDunePackage rec {
   propagatedBuildInputs = [
     async
     core
-    cstruct
     cstruct-async
     mirage-crypto-rng-async
     tls
diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
index 745712cbab52..9fc0656be162 100644
--- a/pkgs/development/ocaml-modules/tls/default.nix
+++ b/pkgs/development/ocaml-modules/tls/default.nix
@@ -1,22 +1,21 @@
 { lib, fetchurl, buildDunePackage
-, cstruct, domain-name, fmt, logs, hkdf, mirage-crypto, mirage-crypto-ec, mirage-crypto-pk, mirage-crypto-rng, ptime, x509
+, domain-name, fmt, logs, hkdf, mirage-crypto, mirage-crypto-ec, mirage-crypto-pk, mirage-crypto-rng, ptime, x509
 , ipaddr
-, alcotest, cstruct-unix, ounit2
+, alcotest, ounit2
 }:
 
 buildDunePackage rec {
   pname = "tls";
-  version = "0.17.5";
+  version = "1.0.1";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-tls/releases/download/v${version}/tls-${version}.tbz";
-    hash = "sha256-iRCIV786b4VyKSWo1KP1nCkdY4wPLi/EXw/a+JKuSBk=";
+    hash = "sha256-2uS1/8gD6ILphIBCWP+KrKe4N9hVbeaEABldpccKjYM=";
   };
 
   minimalOCamlVersion = "4.08";
 
   propagatedBuildInputs = [
-    cstruct
     domain-name
     fmt
     logs
@@ -33,7 +32,6 @@ buildDunePackage rec {
   doCheck = true;
   checkInputs = [
     alcotest
-    cstruct-unix
     ounit2
   ];
 
diff --git a/pkgs/development/ocaml-modules/tls/lwt.nix b/pkgs/development/ocaml-modules/tls/lwt.nix
index b86f41aeaa07..113a705381ca 100644
--- a/pkgs/development/ocaml-modules/tls/lwt.nix
+++ b/pkgs/development/ocaml-modules/tls/lwt.nix
@@ -1,4 +1,4 @@
-{ buildDunePackage, tls, lwt, mirage-crypto-rng-lwt, x509 }:
+{ buildDunePackage, tls, lwt, mirage-crypto-rng-lwt }:
 
 buildDunePackage rec {
   pname = "tls-lwt";
@@ -13,6 +13,5 @@ buildDunePackage rec {
     lwt
     mirage-crypto-rng-lwt
     tls
-    x509
   ];
 }
diff --git a/pkgs/development/ocaml-modules/tls/mirage.nix b/pkgs/development/ocaml-modules/tls/mirage.nix
index 49d2967b27ee..b302a90aecfd 100644
--- a/pkgs/development/ocaml-modules/tls/mirage.nix
+++ b/pkgs/development/ocaml-modules/tls/mirage.nix
@@ -1,5 +1,5 @@
 { buildDunePackage, tls
-, fmt, lwt, mirage-clock, mirage-crypto, mirage-crypto-pk, mirage-flow, mirage-kv, ptime, x509
+, fmt, lwt, mirage-clock, mirage-crypto, mirage-crypto-pk, mirage-flow, mirage-kv, ptime
 }:
 
 buildDunePackage {
@@ -16,7 +16,6 @@ buildDunePackage {
     mirage-kv
     ptime
     tls
-    x509
   ];
 
   meta = tls.meta // {
diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
index aca71e2dfc17..9c71df2e8f65 100644
--- a/pkgs/development/ocaml-modules/x509/default.nix
+++ b/pkgs/development/ocaml-modules/x509/default.nix
@@ -1,24 +1,22 @@
 { lib, fetchurl, buildDunePackage
-, alcotest, cstruct-unix
+, alcotest
 , asn1-combinators, domain-name, fmt, gmap, pbkdf, mirage-crypto, mirage-crypto-ec, mirage-crypto-pk, ipaddr
-, logs, base64
+, logs, base64, ohex
 }:
 
 buildDunePackage rec {
   minimalOCamlVersion = "4.08";
 
   pname = "x509";
-  version = "0.16.5";
-
-  duneVersion = "3";
+  version = "1.0.2";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-x509/releases/download/v${version}/x509-${version}.tbz";
-    hash = "sha256-FJ4lpf6jf2GfsmkL7lwA8BydzzHTNfj/yqs5p1OMzZk=";
+    hash = "sha256-LrUYbLLJTNCWvEZtRXUv5LHdEya2oNTtAbrfm7EE2Bg=";
   };
 
-  checkInputs = [ alcotest cstruct-unix ];
-  propagatedBuildInputs = [ asn1-combinators domain-name fmt gmap mirage-crypto mirage-crypto-pk mirage-crypto-ec pbkdf logs base64 ipaddr ];
+  checkInputs = [ alcotest ];
+  propagatedBuildInputs = [ asn1-combinators domain-name fmt gmap mirage-crypto mirage-crypto-pk mirage-crypto-ec pbkdf logs base64 ipaddr ohex ];
 
   doCheck = true;
 

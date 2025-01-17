From: "rina" <k@rina.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cohttp{,-async,-eio,-http,-lwt-jsoo,-lwt-unix,-lwt,-top}: 5.3.1 -> 6.0.0
Date: Fri, 17 Jan 2025 10:54:13 +0000
Message-ID: <374509.patch.c92f46b437c5@nixpkgs.nixlore.dev>
In-Reply-To: <374509@nixpkgs.nixlore.dev>
References: <374509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374509/commits/c92f46b437c555b2f38f2e2f1782a1d8cd71a12b
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.{cohttp-eio,cohttp-http}: init at 6.0.0

main cohttp package manually updated to 6.0.0

Diff: https://github.com/mirage/ocaml-cohttp/compare/v5.3.1...v6.0.0
---
 .../ocaml-modules/cohttp/default.nix          | 10 ++++--
 pkgs/development/ocaml-modules/cohttp/eio.nix | 35 +++++++++++++++++++
 .../development/ocaml-modules/cohttp/http.nix | 35 +++++++++++++++++++
 .../ocaml-modules/cohttp/lwt-jsoo.nix         |  2 ++
 pkgs/development/ocaml-modules/cohttp/top.nix |  8 ++++-
 pkgs/top-level/ocaml-packages.nix             |  4 +++
 6 files changed, 91 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/cohttp/eio.nix
 create mode 100644 pkgs/development/ocaml-modules/cohttp/http.nix

diff --git a/pkgs/development/ocaml-modules/cohttp/default.nix b/pkgs/development/ocaml-modules/cohttp/default.nix
index 8a3d0bd88f23..d75b876a1d5f 100644
--- a/pkgs/development/ocaml-modules/cohttp/default.nix
+++ b/pkgs/development/ocaml-modules/cohttp/default.nix
@@ -3,6 +3,8 @@
   fetchurl,
   buildDunePackage,
   ppx_sexp_conv,
+  cohttp-http,
+  logs,
   base64,
   jsonm,
   re,
@@ -10,18 +12,19 @@
   uri-sexp,
   fmt,
   alcotest,
+  ppx_expect,
   crowbar,
 }:
 
 buildDunePackage rec {
   pname = "cohttp";
-  version = "5.3.1";
+  version = "6.0.0";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-cohttp/releases/download/v${version}/cohttp-${version}.tbz";
-    hash = "sha256-9eJz08Lyn/R71+Ftsj4fPWzQGkC+ACCJhbxDTIjUV2s=";
+    hash = "sha256-VMw0rxKLNC9K5gimaWUNZmYf/dUDJQ5N6ToaXvHvIqk=";
   };
 
   postPatch = ''
@@ -38,6 +41,8 @@ buildDunePackage rec {
     re
     stringext
     uri-sexp
+    cohttp-http
+    logs
   ];
 
   doCheck = true;
@@ -45,6 +50,7 @@ buildDunePackage rec {
     fmt
     alcotest
     crowbar
+    ppx_expect
   ];
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/cohttp/eio.nix b/pkgs/development/ocaml-modules/cohttp/eio.nix
new file mode 100644
index 000000000000..860723f6c39e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cohttp/eio.nix
@@ -0,0 +1,35 @@
+{
+  buildDunePackage,
+  cohttp,
+  eio,
+  uri,
+  ppx_sexp_conv,
+  logs,
+  sexplib0,
+  ptime,
+}:
+
+buildDunePackage {
+  pname = "cohttp-eio";
+  inherit (cohttp)
+    version
+    src
+    ;
+
+  duneVersion = "3";
+
+  buildInputs = [ ppx_sexp_conv ];
+
+  propagatedBuildInputs = [
+    cohttp
+    eio
+    logs
+    sexplib0
+    uri
+    ptime
+  ];
+
+  meta = cohttp.meta // {
+    description = "CoHTTP implementation using the Lwt concurrency library";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/cohttp/http.nix b/pkgs/development/ocaml-modules/cohttp/http.nix
new file mode 100644
index 000000000000..d7aad10c638f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cohttp/http.nix
@@ -0,0 +1,35 @@
+{
+  buildDunePackage,
+  cohttp,
+  base_quickcheck,
+  alcotest,
+  ppx_expect,
+  crowbar,
+}:
+
+buildDunePackage {
+  pname = "http";
+  inherit (cohttp)
+    version
+    src
+    ;
+
+  duneVersion = "3";
+
+  buildInputs = [ ];
+
+  doCheck = true;
+
+  propagatedBuildInputs = [ ];
+
+  checkInputs = [
+    base_quickcheck
+    alcotest
+    ppx_expect
+    crowbar
+  ];
+
+  meta = cohttp.meta // {
+    description = "Type definitions of HTTP essentials";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/cohttp/lwt-jsoo.nix b/pkgs/development/ocaml-modules/cohttp/lwt-jsoo.nix
index 789466fa9410..0c91265a0623 100644
--- a/pkgs/development/ocaml-modules/cohttp/lwt-jsoo.nix
+++ b/pkgs/development/ocaml-modules/cohttp/lwt-jsoo.nix
@@ -9,6 +9,7 @@
   js_of_ocaml-lwt,
   nodejs,
   lwt_ppx,
+  ppx_expect
 }:
 
 buildDunePackage {
@@ -31,6 +32,7 @@ buildDunePackage {
   checkInputs = [
     nodejs
     lwt_ppx
+    ppx_expect
   ];
 
   meta = cohttp-lwt.meta // {
diff --git a/pkgs/development/ocaml-modules/cohttp/top.nix b/pkgs/development/ocaml-modules/cohttp/top.nix
index 1ed6de0b304c..188ab837e141 100644
--- a/pkgs/development/ocaml-modules/cohttp/top.nix
+++ b/pkgs/development/ocaml-modules/cohttp/top.nix
@@ -1,4 +1,8 @@
-{ buildDunePackage, cohttp }:
+{
+  buildDunePackage,
+  cohttp,
+  ppx_expect,
+}:
 
 buildDunePackage {
   pname = "cohttp-top";
@@ -8,6 +12,8 @@ buildDunePackage {
 
   propagatedBuildInputs = [ cohttp ];
 
+  checkInputs = [ ppx_expect ];
+
   doCheck = true;
 
   meta = cohttp.meta // {
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b22904c70080..92e704870cc6 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -225,6 +225,10 @@ let
 
     cohttp-async = callPackage ../development/ocaml-modules/cohttp/async.nix { };
 
+    cohttp-eio = callPackage ../development/ocaml-modules/cohttp/eio.nix { };
+
+    cohttp-http = callPackage ../development/ocaml-modules/cohttp/http.nix { };
+
     cohttp-lwt = callPackage ../development/ocaml-modules/cohttp/lwt.nix { };
 
     cohttp-lwt-jsoo = callPackage ../development/ocaml-modules/cohttp/lwt-jsoo.nix { };

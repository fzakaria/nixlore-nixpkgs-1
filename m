From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] ocamlPackages.ocsigen_server: 6.0.0 -> 6.0.0-unstable-2025-08-11
Date: Tue, 27 May 2025 20:10:18 +0000
Message-ID: <411517.patch.7bbc4475d8ee@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517/commits/7bbc4475d8eeff816aa2dfd7a446581068cf827c
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocsigen-server/conduit.patch              | 14 ------------
 .../ocaml-modules/ocsigen-server/default.nix  | 22 +++++--------------
 2 files changed, 6 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/ocsigen-server/conduit.patch

diff --git a/pkgs/development/ocaml-modules/ocsigen-server/conduit.patch b/pkgs/development/ocaml-modules/ocsigen-server/conduit.patch
deleted file mode 100644
index 5aaac2407e32..000000000000
--- a/pkgs/development/ocaml-modules/ocsigen-server/conduit.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/server/ocsigen_cohttp.ml b/src/server/ocsigen_cohttp.ml
-index 66895339..edbfcbf2 100644
---- a/src/server/ocsigen_cohttp.ml
-+++ b/src/server/ocsigen_cohttp.ml
-@@ -105,7 +105,8 @@ let handler ~ssl ~address ~port ~connector (flow, conn) request body =
-   let rec getsockname = function
-     | `TCP (ip, port) -> Unix.ADDR_INET (Ipaddr_unix.to_inet_addr ip, port)
-     | `Unix_domain_socket path -> Unix.ADDR_UNIX path
--    | `TLS (_, edn) -> getsockname edn
-+    | `TLS (_, edn) -> getsockname (edn :> Conduit_lwt_unix.endp)
-+    | `TLS_tunnel _ -> raise (Failure "TLS tunnel not supported")
-     | `Unknown err -> raise (Failure ("resolution failed: " ^ err))
-     | `Vchan_direct _ -> raise (Failure "VChan not supported")
-     | `Vchan_domain_socket _ -> raise (Failure "VChan not supported")
diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index 2e758c0545bf..b0dcac2f2f42 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -22,6 +22,7 @@
   cohttp-lwt-unix,
   lwt_log,
   re,
+  logs-syslog,
   cryptokit,
   xml-light,
   ipaddr,
@@ -51,8 +52,8 @@ let
   ];
 in
 
-buildDunePackage rec {
-  version = "6.0.0";
+buildDunePackage {
+  version = "6.0.0-unstable-2025-08-11";
   pname = "ocsigenserver";
 
   minimalOCamlVersion = "4.08";
@@ -60,12 +61,10 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "ocsigenserver";
-    tag = version;
-    hash = "sha256-T3bgPZpDO6plgebLJDBtBuR2eR/bN3o24UAUv1VwgtI=";
+    rev = "0d3c74d71fbdf738d1e45a98814b7ebdd1efe6c1";
+    hash = "sha256-KEHTw4cCPRJSE4SAnUFWzeoiEz8y9nUQFpaFiNxAsiU=";
   };
 
-  patches = [ ./conduit.patch ];
-
   nativeBuildInputs = [
     makeWrapper
     which
@@ -84,23 +83,14 @@ buildDunePackage rec {
     lwt_log
     lwt_ssl
     re
+    logs-syslog
     xml-light
   ];
 
-  configureFlags = [
-    "--root $(out)"
-    "--prefix /"
-    "--temproot ''"
-  ];
-
   dontAddPrefix = true;
   dontAddStaticConfigureFlags = true;
   configurePlatforms = [ ];
 
-  postConfigure = ''
-    make -C src confs
-  '';
-
   postInstall = ''
     make install.files
   '';

From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.caqti: 2.1.1 -> 2.2.4
Date: Mon, 16 Jun 2025 17:39:08 +0000
Message-ID: <417289.patch.177303c75def@nixpkgs.nixlore.dev>
In-Reply-To: <417289@nixpkgs.nixlore.dev>
References: <417289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417289/commits/177303c75defb8f0257a7a9eb9872ba0b402d660
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/caqti/async.nix          | 2 +-
 pkgs/development/ocaml-modules/caqti/default.nix        | 6 ++++--
 pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix | 6 +++++-
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/caqti/async.nix b/pkgs/development/ocaml-modules/caqti/async.nix
index 5db8fda9d77b..008110e38465 100644
--- a/pkgs/development/ocaml-modules/caqti/async.nix
+++ b/pkgs/development/ocaml-modules/caqti/async.nix
@@ -10,7 +10,7 @@ buildDunePackage {
   pname = "caqti-async";
   inherit (caqti) version src;
 
-  minimalOCamlVersion = "4.14";
+  minimalOCamlVersion = "5.0";
 
   propagatedBuildInputs = [
     async_kernel
diff --git a/pkgs/development/ocaml-modules/caqti/default.nix b/pkgs/development/ocaml-modules/caqti/default.nix
index 5e04b4258bbe..d2a5669d1c4e 100644
--- a/pkgs/development/ocaml-modules/caqti/default.nix
+++ b/pkgs/development/ocaml-modules/caqti/default.nix
@@ -8,6 +8,7 @@
   dune-site,
   ipaddr,
   logs,
+  lru,
   lwt-dllist,
   mtime,
   ptime,
@@ -16,13 +17,13 @@
 
 buildDunePackage rec {
   pname = "caqti";
-  version = "2.1.1";
+  version = "2.2.4";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/paurkedal/ocaml-caqti/releases/download/v${version}/caqti-v${version}.tbz";
-    hash = "sha256-SDpTX0HiZBkX/BgyzkrRX/w/ToKDsbMBiiYXNJWDCQo=";
+    hash = "sha256-uOpDKCAVTsCVEyxPeyRLBs2FU+CyA1GFuETZxPMK+Ls=";
   };
 
   buildInputs = [ dune-site ];
@@ -32,6 +33,7 @@ buildDunePackage rec {
     domain-name
     ipaddr
     logs
+    lru
     lwt-dllist
     mtime
     ptime
diff --git a/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix b/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix
index 1387b0ff1a92..03cefdc7737e 100644
--- a/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix
+++ b/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix
@@ -3,6 +3,7 @@
   caqti,
   ocaml_sqlite3,
   alcotest,
+  dune-site,
 }:
 
 buildDunePackage {
@@ -14,7 +15,10 @@ buildDunePackage {
     ocaml_sqlite3
   ];
 
-  checkInputs = [ alcotest ];
+  checkInputs = [
+    alcotest
+    dune-site
+  ];
 
   doCheck = true;
 

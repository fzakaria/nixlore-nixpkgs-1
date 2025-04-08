From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.qcheck:_0.24_=E2=86=92_0.25?=
Date: Tue, 08 Apr 2025 07:40:10 +0000
Message-ID: <397022.patch.d6b6fbe5b693@nixpkgs.nixlore.dev>
In-Reply-To: <397022@nixpkgs.nixlore.dev>
References: <397022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397022/commits/d6b6fbe5b693f21f596ab6f0893c04d251fbaf71
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.ppx_deriving_qcheck: keep at 0.6
---
 pkgs/development/ocaml-modules/qcheck/alcotest.nix |  2 --
 pkgs/development/ocaml-modules/qcheck/core.nix     |  6 +++---
 pkgs/development/ocaml-modules/qcheck/default.nix  |  2 --
 pkgs/development/ocaml-modules/qcheck/ounit.nix    |  6 ++----
 .../ocaml-modules/qcheck/ppx_deriving_qcheck.nix   | 14 +++++++++-----
 5 files changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/ocaml-modules/qcheck/alcotest.nix b/pkgs/development/ocaml-modules/qcheck/alcotest.nix
index 9ddcdcc1d5e5..e5a6d52cc45c 100644
--- a/pkgs/development/ocaml-modules/qcheck/alcotest.nix
+++ b/pkgs/development/ocaml-modules/qcheck/alcotest.nix
@@ -9,8 +9,6 @@ buildDunePackage {
 
   inherit (qcheck-core) version src patches;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [
     qcheck-core
     alcotest
diff --git a/pkgs/development/ocaml-modules/qcheck/core.nix b/pkgs/development/ocaml-modules/qcheck/core.nix
index b266f47ffcfa..bfa2cffdc4c2 100644
--- a/pkgs/development/ocaml-modules/qcheck/core.nix
+++ b/pkgs/development/ocaml-modules/qcheck/core.nix
@@ -6,15 +6,15 @@
 
 buildDunePackage rec {
   pname = "qcheck-core";
-  version = "0.24";
+  version = "0.25";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "c-cube";
     repo = "qcheck";
-    rev = "v${version}";
-    hash = "sha256-iuFlmSeUhumeWhqHlaNqDjReRf8c4e76hhT27DK3+/g=";
+    tag = "v${version}";
+    hash = "sha256-Z89jJ21zm89wb9m5HthnbHdnE9iXLyaH9k8S+FAWkKQ=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/qcheck/default.nix b/pkgs/development/ocaml-modules/qcheck/default.nix
index 7189c2fb3461..a1749cfc60dd 100644
--- a/pkgs/development/ocaml-modules/qcheck/default.nix
+++ b/pkgs/development/ocaml-modules/qcheck/default.nix
@@ -5,8 +5,6 @@ buildDunePackage {
 
   inherit (qcheck-ounit) version src patches;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [ qcheck-ounit ];
 
   meta = qcheck-ounit.meta // {
diff --git a/pkgs/development/ocaml-modules/qcheck/ounit.nix b/pkgs/development/ocaml-modules/qcheck/ounit.nix
index 6a09f20dfdf0..31c24ab1f7fe 100644
--- a/pkgs/development/ocaml-modules/qcheck/ounit.nix
+++ b/pkgs/development/ocaml-modules/qcheck/ounit.nix
@@ -1,7 +1,7 @@
 {
   buildDunePackage,
   qcheck-core,
-  ounit,
+  ounit2,
 }:
 
 buildDunePackage {
@@ -9,11 +9,9 @@ buildDunePackage {
 
   inherit (qcheck-core) version src patches;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [
     qcheck-core
-    ounit
+    ounit2
   ];
 
   meta = qcheck-core.meta // {
diff --git a/pkgs/development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix b/pkgs/development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix
index 70bf69ecacf7..bc45242a719c 100644
--- a/pkgs/development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix
+++ b/pkgs/development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix
@@ -1,6 +1,6 @@
 {
   buildDunePackage,
-  qcheck-core,
+  fetchFromGitHub,
   qcheck,
   ppxlib,
   ppx_deriving,
@@ -8,10 +8,14 @@
 
 buildDunePackage {
   pname = "ppx_deriving_qcheck";
+  version = "0.6";
 
-  inherit (qcheck-core) version src patches;
-
-  duneVersion = "3";
+  src = fetchFromGitHub {
+    owner = "c-cube";
+    repo = "qcheck";
+    tag = "v0.24";
+    hash = "sha256-iuFlmSeUhumeWhqHlaNqDjReRf8c4e76hhT27DK3+/g=";
+  };
 
   propagatedBuildInputs = [
     qcheck
@@ -19,7 +23,7 @@ buildDunePackage {
     ppx_deriving
   ];
 
-  meta = qcheck-core.meta // {
+  meta = qcheck.meta // {
     description = "PPX Deriver for QCheck";
   };
 }

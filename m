From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spade: 0.5.0 -> 0.6.0
Date: Tue, 20 Feb 2024 23:50:47 +0000
Message-ID: <290312.patch.2d3e5c5eade3@nixpkgs.nixlore.dev>
In-Reply-To: <290312@nixpkgs.nixlore.dev>
References: <290312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290312/commits/2d3e5c5eade38b7b2af4672b7c9482d140907187
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spade/Cargo.lock  | 32 +++++++++++++++----------------
 pkgs/by-name/sp/spade/package.nix |  9 ++-------
 2 files changed, 18 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/sp/spade/Cargo.lock b/pkgs/by-name/sp/spade/Cargo.lock
index 02f87b96c6b8..cb63ead6b4b1 100644
--- a/pkgs/by-name/sp/spade/Cargo.lock
+++ b/pkgs/by-name/sp/spade/Cargo.lock
@@ -1055,7 +1055,7 @@ checksum = "942b4a808e05215192e39f4ab80813e599068285906cc91aa64f923db842bd5a"
 
 [[package]]
 name = "spade"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "atty",
  "clap",
@@ -1090,7 +1090,7 @@ dependencies = [
 
 [[package]]
 name = "spade-ast"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "num",
  "spade-common",
@@ -1098,7 +1098,7 @@ dependencies = [
 
 [[package]]
 name = "spade-ast-lowering"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "itertools",
  "local-impl",
@@ -1116,7 +1116,7 @@ dependencies = [
 
 [[package]]
 name = "spade-common"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1142,7 +1142,7 @@ dependencies = [
 
 [[package]]
 name = "spade-diagnostics"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1159,7 +1159,7 @@ dependencies = [
 
 [[package]]
 name = "spade-hir"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "colored",
@@ -1177,7 +1177,7 @@ dependencies = [
 
 [[package]]
 name = "spade-hir-lowering"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1202,7 +1202,7 @@ dependencies = [
 
 [[package]]
 name = "spade-macros"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "proc-macro-error",
  "proc-macro2",
@@ -1213,7 +1213,7 @@ dependencies = [
 
 [[package]]
 name = "spade-mir"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1234,7 +1234,7 @@ dependencies = [
 
 [[package]]
 name = "spade-parser"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
@@ -1253,7 +1253,7 @@ dependencies = [
 
 [[package]]
 name = "spade-python"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "color-eyre",
@@ -1282,7 +1282,7 @@ dependencies = [
 
 [[package]]
 name = "spade-simulation-ext"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "color-eyre",
@@ -1310,7 +1310,7 @@ dependencies = [
 
 [[package]]
 name = "spade-tests"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan-reporting 0.12.0",
  "colored",
@@ -1338,7 +1338,7 @@ dependencies = [
 
 [[package]]
 name = "spade-typeinference"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "assert_matches",
  "codespan",
@@ -1361,7 +1361,7 @@ dependencies = [
 
 [[package]]
 name = "spade-types"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "num",
  "serde",
@@ -1370,7 +1370,7 @@ dependencies = [
 
 [[package]]
 name = "spade-wordlength-inference"
-version = "0.4.0"
+version = "0.6.0"
 dependencies = [
  "codespan",
  "codespan-reporting 0.12.0",
diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index b8e00125753c..55a6088bad61 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -6,13 +6,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "spade";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitLab {
     owner = "spade-lang";
     repo = "spade";
     rev = "v${version}";
-    hash = "sha256-PvheMYpsDWAXPf8K3K8yloCH0UTjzzVPuMBlcGC1xKU=";
+    hash = "sha256-MNMKUhXVBhSn91uTVCuxozJ2BVFQAX/YdnCPOztGQyM=";
     # only needed for vatch, which contains test data
     fetchSubmodules = true;
   };
@@ -26,11 +26,6 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  # Cargo.lock is outdated
-  postConfigure = ''
-    cargo metadata --offline
-  '';
-
   meta = with lib; {
     description = "A better hardware description language";
     homepage = "https://gitlab.com/spade-lang/spade";

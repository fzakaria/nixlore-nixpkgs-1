From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/71] faiss: switch to finalAttrs to express dependencies and ease use of overrideAttrs
Date: Tue, 23 Apr 2024 03:54:30 +0000
Message-ID: <306172.patch.8ed2db1d9367@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/8ed2db1d936793fc6c7b6aef02d03bfaa1d796db
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/faiss/default.nix   | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 5804c7d627e9..78e2f5e89c02 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -26,10 +26,7 @@
 }@inputs:
 
 let
-  pname = "faiss";
-  version = "1.8.0";
-
-  inherit (cudaPackages) flags backendStdenv;
+  inherit (cudaPackages) backendStdenv flags;
 
   stdenv = if cudaSupport then backendStdenv else inputs.stdenv;
 
@@ -43,8 +40,9 @@ let
     (cudaPackages.cuda_profiler_api or cudaPackages.cuda_nvprof)
   ];
 in
-stdenv.mkDerivation {
-  inherit pname version;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "faiss";
+  version = "1.8.0";
 
   outputs = [
     "out"
@@ -53,8 +51,8 @@ stdenv.mkDerivation {
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
-    repo = pname;
-    rev = "v${version}";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
     hash = "sha256-nS8nhkNGGb2oAJKfr/MIAZjAwMxBGbNd16/CkEtv67I=";
   };
 
@@ -131,7 +129,7 @@ stdenv.mkDerivation {
 
     tests = {
       runDemos =
-        runCommand "${pname}-run-demos" { buildInputs = [ faiss.demos ]; }
+        runCommand "${finalAttrs.pname}-run-demos" { buildInputs = [ faiss.demos ]; }
           # There are more demos, we run just the one that documentation mentions
           ''
             demo_ivfpq_indexing && touch $out
@@ -151,4 +149,4 @@ stdenv.mkDerivation {
     # error: use of undeclared identifier 'SWIGTYPE_p_long'
     broken = stdenv.isDarwin;
   };
-}
+})

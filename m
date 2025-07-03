From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_flow:_0.238.3_=E2=86=92_0.274.2?=
Date: Thu, 03 Jul 2025 20:11:44 +0000
Message-ID: <422195.patch.6325d80f13e6@nixpkgs.nixlore.dev>
In-Reply-To: <422195@nixpkgs.nixlore.dev>
References: <422195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422195/commits/6325d80f13e6c995aa6e970375057c7b6e2e5b8c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/flow/default.nix | 14 +++++---------
 pkgs/top-level/all-packages.nix                  |  4 +---
 2 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
index d11ea977b5af..07732200ee8a 100644
--- a/pkgs/development/tools/analysis/flow/default.nix
+++ b/pkgs/development/tools/analysis/flow/default.nix
@@ -7,19 +7,15 @@
 
 stdenv.mkDerivation rec {
   pname = "flow";
-  version = "0.238.3";
+  version = "0.274.2";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "flow";
-    rev = "v${version}";
-    hash = "sha256-WlHta/wXTULehopXeIUdNAQb12Lf0SJnm1HIVHTDshA=";
+    tag = "v${version}";
+    hash = "sha256-ZktRFFgPvIfbsAY3C6g3s3zqX3wES+QShu811m183cA=";
   };
 
-  postPatch = ''
-    substituteInPlace src/services/inference/check_cache.ml --replace 'Core_kernel' 'Core'
-  '';
-
   makeFlags = [ "FLOW_RELEASE=1" ];
 
   installPhase = ''
@@ -39,12 +35,12 @@ stdenv.mkDerivation rec {
   buildInputs = (
     with ocamlPackages;
     [
-      core_kernel
+      camlp-streams
       dtoa
       fileutils
       lwt_log
       lwt_ppx
-      ocaml_lwt
+      lwt
       ppx_deriving
       ppx_gen_rec
       ppx_let
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 970167f0b016..b488009733b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7235,9 +7235,7 @@ with pkgs;
     haskellPackages.callPackage ../tools/misc/fffuu { }
   );
 
-  flow = callPackage ../development/tools/analysis/flow {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
+  flow = callPackage ../development/tools/analysis/flow { };
 
   framac = callPackage ../by-name/fr/framac/package.nix {
     ocamlPackages = ocaml-ng.ocamlPackages_5_2;

From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rocqPackages.vsrocq-language-server: 2.4.3 -> 2.5.1
Date: Fri, 11 Dec 2026 22:11:11 +0000
Message-ID: <601052.patch.d84834c72955@nixpkgs.nixlore.dev>
In-Reply-To: <601052@nixpkgs.nixlore.dev>
References: <601052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601052/commits/d84834c72955b0d213d7389910f6ce34e96efbf3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e12f651fdf31c5985793b4a46369716597d852d)
---
 .../development/ocaml-modules/memprof-limits/default.nix | 1 +
 .../rocq-modules/vsrocq-language-server/default.nix      | 9 ++++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index 2ced27cce3d3..7f1d9694ffe2 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -15,6 +15,7 @@ buildDunePackage (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash = "sha256-Pmuln5TihPoPZuehZlqPfERif6lf7O+0454kW9y3aKc=";
   };
+  nativeBuildInputs = [ cppo ];
 
   minimalOCamlVersion = "4.12";
 
diff --git a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
index c0499a3688c3..40e5f4e66702 100644
--- a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
+++ b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
@@ -17,7 +17,7 @@ let
     in
     lib.switch rocq-core.rocq-version [
       # When updating the default version here, also update the VsRocq VS Code extension
-      (case (lib.versions.range "8.18" "9.1") "2.4.3")
+      (case (lib.versions.range "8.18" "9.3") "2.5.1")
     ] null;
   location = {
     domain = "github.com";
@@ -29,8 +29,9 @@ let
     release."2.3.3".sha256 = "sha256-wgn28wqWhZS4UOLUblkgXQISgLV+XdSIIEMx9uMT/ig=";
     release."2.3.4".sha256 = "sha256-v1hQjE8U1o2VYOlUjH0seIsNG+NrMNZ8ixt4bQNyGvI=";
     release."2.4.3".sha256 = "sha256-R/fpTiYZ9uvtKQcWD4jwUZPvUrcdvHc/wpoTrdkEQoQ=";
-    releaseRev = v: "v${v}";
-
+    release."2.5.0".sha256 = "sha256-TJO5RLPqWETqYZ9qxWMVi787nFdyuI2yqK3lVZR65xI=";
+    release."2.5.1".sha256 = "sha256-4s0L0JHUR7u5wvhexIG7SduJlq4LKejjX2bkIipvNXw=";
+    releaseRev = v: "v" + v;
     inherit location;
   };
   fetched = fetch (if version != null then version else defaultVersion);
@@ -60,6 +61,8 @@ ocamlPackages.buildDunePackage {
     lsp
     sel
     ppx_optcomp
+    ppx_blob
+    memprof-limits
   ]);
   preBuild = ''
     make dune-files

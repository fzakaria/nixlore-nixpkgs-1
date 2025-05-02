From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coqPackages.mathcomp-boot: init at master (future 2.5.0)
Date: Fri, 02 May 2025 18:36:33 +0000
Message-ID: <403709.patch.fccd464e1285@nixpkgs.nixlore.dev>
In-Reply-To: <403709@nixpkgs.nixlore.dev>
References: <403709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403709/commits/fccd464e128587a87849a5b205e29602b2b2dd83
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/mathcomp-analysis/default.nix |  1 +
 .../coq-modules/mathcomp/default.nix          | 57 ++++++++++++++-----
 pkgs/top-level/coq-packages.nix               |  2 +
 3 files changed, 45 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index ff38f083b118..419a8d689350 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -167,6 +167,7 @@ let
     package:
     let
       classical-deps = [
+        mathcomp.ssreflect
         mathcomp.algebra
         mathcomp-finmap
       ];
diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index c3c06e438da5..b9cc26880506 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -131,22 +131,28 @@ let
   releaseRev = v: "mathcomp-${v}";
 
   # list of core mathcomp packages sorted by dependency order
-  packages = [
-    "ssreflect"
-    "fingroup"
-    "algebra"
-    "solvable"
-    "field"
-    "character"
-    "all"
-  ];
+  packages = {
+    "boot" = [ ];
+    "order" = [ "boot" ];
+    "fingroup" = [ "boot" ];
+    "ssreflect" = [
+      "boot"
+      "order"
+    ];
+    "algebra" = [
+      "order"
+      "fingroup"
+    ];
+    "solvable" = [ "algebra" ];
+    "field" = [ "solvable" ];
+    "character" = [ "field" ];
+    "all" = [ "character" ];
+  };
 
   mathcomp_ =
     package:
     let
-      mathcomp-deps = lib.optionals (package != "single") (
-        map mathcomp_ (lib.head (lib.splitList (lib.pred.equal package) packages))
-      );
+      mathcomp-deps = lib.optionals (package != "single") (map mathcomp_ packages.${package});
       pkgpath = if package == "single" then "." else package;
       pname = if package == "single" then "mathcomp" else "mathcomp-${package}";
       pkgallMake = ''
@@ -188,7 +194,7 @@ let
             + ''
               # handle mathcomp < 2.4.0 which had an extra base mathcomp directory
               test -d mathcomp && cd mathcomp
-              cd ${pkgpath}
+              cd ${pkgpath} || cd ssreflect  # before 2.5, boot didn't exist, make it behave as ssreflect
             ''
             + lib.optionalString (package == "all") pkgallMake;
 
@@ -202,7 +208,7 @@ let
             ];
           };
         }
-        // lib.optionalAttrs (package != "single") { passthru = lib.genAttrs packages mathcomp_; }
+        // lib.optionalAttrs (package != "single") { passthru = lib.mapAttrs (p: _: mathcomp_ p) packages; }
         // lib.optionalAttrs withDoc {
           htmldoc_template = fetchzip {
             url = "https://github.com/math-comp/math-comp.github.io/archive/doc-1.12.0.zip";
@@ -264,7 +270,28 @@ let
           propagatedBuildInputs = o.propagatedBuildInputs ++ [ stdlib ];
         }
       );
+      # boot and order packages didn't exist before 2.5,
+      # so make boot behave as ssreflect then (c.f., above)
+      # and building nothing in order and ssreflect
+      patched-derivation5 = patched-derivation4.overrideAttrs (
+        o:
+        lib.optionalAttrs
+          (
+            lib.elem package [
+              "order"
+              "ssreflect"
+            ]
+            && o.version != null
+            && o.version != "dev"
+            && lib.versions.isLt "2.5" o.version
+          )
+          {
+            preBuild = "";
+            buildPhase = "echo doing nothing";
+            installPhase = "echo doing nothing";
+          }
+      );
     in
-    patched-derivation4;
+    patched-derivation5;
 in
 mathcomp_ (if single then "single" else "all")
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 7d432736eb88..bea74cbd4388 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -129,6 +129,8 @@ let
       math-classes = callPackage ../development/coq-modules/math-classes { };
       mathcomp = callPackage ../development/coq-modules/mathcomp { };
       ssreflect = self.mathcomp.ssreflect;
+      mathcomp-boot = self.mathcomp.boot;
+      mathcomp-order = self.mathcomp.order;
       mathcomp-ssreflect = self.mathcomp.ssreflect;
       mathcomp-fingroup = self.mathcomp.fingroup;
       mathcomp-algebra = self.mathcomp.algebra;

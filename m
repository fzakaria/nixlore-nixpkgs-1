From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.camlp5: remove spurious indentation
Date: Fri, 21 Mar 2025 18:21:01 +0000
Message-ID: <391914.patch.1c3ea089b44e@nixpkgs.nixlore.dev>
In-Reply-To: <391914@nixpkgs.nixlore.dev>
References: <391914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391914/commits/1c3ea089b44e6fd5cb43d015b793ab932627d116
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/camlp5/default.nix            | 132 +++++++++---------
 1 file changed, 66 insertions(+), 66 deletions(-)

diff --git a/pkgs/development/tools/ocaml/camlp5/default.nix b/pkgs/development/tools/ocaml/camlp5/default.nix
index afcaa4d183ee..c7a477e0cf23 100644
--- a/pkgs/development/tools/ocaml/camlp5/default.nix
+++ b/pkgs/development/tools/ocaml/camlp5/default.nix
@@ -17,81 +17,81 @@ if lib.versionOlder ocaml.version "4.02" then
   throw "camlp5 is not available for OCaml ${ocaml.version}"
 else
 
-  let
-    params =
-      if lib.versionAtLeast ocaml.version "4.12" && !legacy then
-        rec {
-          version = "8.03.01";
+let
+  params =
+    if lib.versionAtLeast ocaml.version "4.12" && !legacy then
+      rec {
+        version = "8.03.01";
 
-          src = fetchFromGitHub {
-            owner = "camlp5";
-            repo = "camlp5";
-            rev = version;
-            hash = "sha256-GnNSCfnizazMT5kgib7u5PIb2kWsnqpL33RsPEK4JvM=";
-          };
+        src = fetchFromGitHub {
+          owner = "camlp5";
+          repo = "camlp5";
+          rev = version;
+          hash = "sha256-GnNSCfnizazMT5kgib7u5PIb2kWsnqpL33RsPEK4JvM=";
+        };
 
-          nativeBuildInputs = [
-            makeWrapper
-            ocaml
-            findlib
-            perl
-          ];
-          buildInputs = [
-            bos
-            re
-            rresult
-          ];
-          propagatedBuildInputs = [ camlp-streams ];
+        nativeBuildInputs = [
+          makeWrapper
+          ocaml
+          findlib
+          perl
+        ];
+        buildInputs = [
+          bos
+          re
+          rresult
+        ];
+        propagatedBuildInputs = [ camlp-streams ];
 
-        }
-      else
-        rec {
-          version = "7.14";
-          src = fetchFromGitHub {
-            owner = "camlp5";
-            repo = "camlp5";
-            rev = "rel${builtins.replaceStrings [ "." ] [ "" ] version}";
-            sha256 = "1dd68bisbpqn5lq2pslm582hxglcxnbkgfkwhdz67z4w9d5nvr7w";
-          };
-          nativeBuildInputs = [
-            ocaml
-            perl
-          ];
+      }
+    else
+      rec {
+        version = "7.14";
+        src = fetchFromGitHub {
+          owner = "camlp5";
+          repo = "camlp5";
+          rev = "rel${builtins.replaceStrings [ "." ] [ "" ] version}";
+          sha256 = "1dd68bisbpqn5lq2pslm582hxglcxnbkgfkwhdz67z4w9d5nvr7w";
         };
-  in
+        nativeBuildInputs = [
+          ocaml
+          perl
+        ];
+      };
+in
 
-  stdenv.mkDerivation (
-    params
-    // {
+stdenv.mkDerivation (
+  params
+  // {
 
-      pname = "ocaml${ocaml.version}-camlp5";
+    pname = "ocaml${ocaml.version}-camlp5";
 
-      strictDeps = true;
+    strictDeps = true;
 
-      prefixKey = "-prefix ";
+    prefixKey = "-prefix ";
 
-      preConfigure = ''
-        configureFlagsArray=(--strict --libdir $out/lib/ocaml/${ocaml.version}/site-lib)
-        patchShebangs ./config/find_stuffversion.pl etc/META.pl
-      '';
+    preConfigure = ''
+      configureFlagsArray=(--strict --libdir $out/lib/ocaml/${ocaml.version}/site-lib)
+      patchShebangs ./config/find_stuffversion.pl etc/META.pl
+    '';
 
-      buildFlags = [ "world.opt" ];
+    buildFlags = [ "world.opt" ];
 
-      dontStrip = true;
+    dontStrip = true;
 
-      meta = with lib; {
-        description = "Preprocessor-pretty-printer for OCaml";
-        longDescription = ''
-          Camlp5 is a preprocessor and pretty-printer for OCaml programs.
-          It also provides parsing and printing tools.
-        '';
-        homepage = "https://camlp5.github.io/";
-        license = licenses.bsd3;
-        platforms = ocaml.meta.platforms or [ ];
-        maintainers = with maintainers; [
-          maggesi
-          vbgl
-        ];
-      };
-    }
-  )
+    meta = with lib; {
+      description = "Preprocessor-pretty-printer for OCaml";
+      longDescription = ''
+        Camlp5 is a preprocessor and pretty-printer for OCaml programs.
+        It also provides parsing and printing tools.
+      '';
+      homepage = "https://camlp5.github.io/";
+      license = licenses.bsd3;
+      platforms = ocaml.meta.platforms or [ ];
+      maintainers = with maintainers; [
+        maggesi
+        vbgl
+      ];
+    };
+  }
+)

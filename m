From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.metacoq: 1.3.4 -> 1.4
Date: Sat, 10 May 2025 20:41:38 +0000
Message-ID: <405977.patch.f10d325ca198@nixpkgs.nixlore.dev>
In-Reply-To: <405977@nixpkgs.nixlore.dev>
References: <405977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405977/commits/f10d325ca198f388a3f3b945fffb574fbc867336
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/metarocq/default.nix          | 142 ++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  12 ++
 2 files changed, 154 insertions(+)
 create mode 100644 pkgs/development/coq-modules/metarocq/default.nix

diff --git a/pkgs/development/coq-modules/metarocq/default.nix b/pkgs/development/coq-modules/metarocq/default.nix
new file mode 100644
index 000000000000..6eea8465cc67
--- /dev/null
+++ b/pkgs/development/coq-modules/metarocq/default.nix
@@ -0,0 +1,142 @@
+{
+  lib,
+  mkCoqDerivation,
+  single ? false,
+  coq,
+  equations,
+  version ? null,
+}@args:
+
+let
+  repo = "metarocq";
+  owner = "MetaRocq";
+  defaultVersion = lib.switch coq.coq-version [
+    {
+      case = "9.0";
+      out = "1.4-9.0";
+    }
+  ] null;
+  release = {
+    "1.4-9.0".sha256 = "sha256-5QecDAMkvgfDPZ7/jDfnOgcE+Eb1LTAozP7nz6nkuxg=";
+  };
+  releaseRev = v: "v${v}";
+
+  # list of core metarocq packages and their dependencies
+  packages = {
+    "utils" = [ ];
+    "common" = [ "utils" ];
+    "template-rocq" = [ "common" ];
+    "pcuic" = [ "common" ];
+    "safechecker" = [ "pcuic" ];
+    "template-pcuic" = [
+      "template-rocq"
+      "pcuic"
+    ];
+    "erasure" = [
+      "safechecker"
+      "template-pcuic"
+    ];
+    "quotation" = [
+      "template-rocq"
+      "pcuic"
+      "template-pcuic"
+    ];
+    "safechecker-plugin" = [
+      "template-pcuic"
+      "safechecker"
+    ];
+    "erasure-plugin" = [
+      "template-pcuic"
+      "erasure"
+    ];
+    "translations" = [ "template-rocq" ];
+    "all" = [
+      "safechecker-plugin"
+      "erasure-plugin"
+      "translations"
+      "quotation"
+    ];
+  };
+
+  template-rocq = metarocq_ "template-rocq";
+
+  metarocq_ =
+    package:
+    let
+      metarocq-deps = lib.optionals (package != "single") (map metarocq_ packages.${package});
+      pkgpath = if package == "single" then "./" else "./${package}";
+      pname = if package == "all" then "metarocq" else "metarocq-${package}";
+      pkgallMake = ''
+        mkdir all
+        echo "all:" > all/Makefile
+        echo "install:" >> all/Makefile
+      '';
+      derivation = mkCoqDerivation (
+        {
+          inherit
+            version
+            pname
+            defaultVersion
+            release
+            releaseRev
+            repo
+            owner
+            ;
+
+          mlPlugin = true;
+          propagatedBuildInputs = [
+            equations
+            coq.ocamlPackages.zarith
+            coq.ocamlPackages.stdlib-shims
+          ] ++ metarocq-deps;
+
+          patchPhase = ''
+            patchShebangs ./configure.sh
+            patchShebangs ./template-rocq/update_plugin.sh
+            patchShebangs ./template-rocq/gen-src/to-lower.sh
+            patchShebangs ./safechecker-plugin/clean_extraction.sh
+            patchShebangs ./erasure-plugin/clean_extraction.sh
+            echo "CAMLFLAGS+=-w -60 # Unused module" >> ./safechecker/Makefile.plugin.local
+            sed -i -e 's/mv $i $newi;/mv $i tmp; mv tmp $newi;/' ./template-rocq/gen-src/to-lower.sh ./safechecker-plugin/clean_extraction.sh ./erasure-plugin/clean_extraction.sh
+          '';
+
+          configurePhase =
+            lib.optionalString (package == "all") pkgallMake
+            + ''
+              touch ${pkgpath}/metarocq-config
+            ''
+            +
+              lib.optionalString
+                (lib.elem package [
+                  "erasure"
+                  "template-pcuic"
+                  "quotation"
+                  "safechecker-plugin"
+                  "erasure-plugin"
+                  "translations"
+                ])
+                ''
+                  echo  "-I ${template-rocq}/lib/coq/${coq.coq-version}/user-contrib/MetaRocq/Template/" > ${pkgpath}/metarocq-config
+                ''
+            + lib.optionalString (package == "single") ''
+              ./configure.sh local
+            '';
+
+          preBuild = ''
+            cd ${pkgpath}
+          '';
+
+          meta = {
+            homepage = "https://metarocq.github.io/";
+            license = lib.licenses.mit;
+            maintainers = with lib.maintainers; [ cohencyril ];
+          };
+        }
+        // lib.optionalAttrs (package != "single") {
+          passthru = lib.mapAttrs (package: deps: metarocq_ package) packages;
+        }
+      );
+    in
+    derivation;
+in
+metarocq_ (if single then "single" else "all")
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index bea74cbd4388..f6392c70d39a 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -167,6 +167,18 @@ let
       metacoq-erasure-plugin = self.metacoq.erasure-plugin;
       metacoq-translations = self.metacoq.translations;
       metalib = callPackage ../development/coq-modules/metalib { };
+      metarocq = callPackage ../development/coq-modules/metarocq { };
+      metarocq-utils = self.metarocq.utils;
+      metarocq-common = self.metarocq.common;
+      metarocq-template-rocq = self.metarocq.template-rocq;
+      metarocq-pcuic = self.metarocq.pcuic;
+      metarocq-safechecker = self.metarocq.safechecker;
+      metarocq-template-pcuic = self.metarocq.template-pcuic;
+      metarocq-erasure = self.metarocq.erasure;
+      metarocq-quotation = self.metarocq.quotation;
+      metarocq-safechecker-plugin = self.metarocq.safechecker-plugin;
+      metarocq-erasure-plugin = self.metarocq.erasure-plugin;
+      metarocq-translations = self.metarocq.translations;
       mtac2 = callPackage ../development/coq-modules/mtac2 { };
       multinomials = callPackage ../development/coq-modules/multinomials { };
       odd-order = callPackage ../development/coq-modules/odd-order { };

From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.rocq-elpi: init at 2.5.0
Date: Tue, 18 Feb 2025 10:45:13 +0000
Message-ID: <383074.patch.abcd729047a3@nixpkgs.nixlore.dev>
In-Reply-To: <383074@nixpkgs.nixlore.dev>
References: <383074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383074/commits/abcd729047a398887aa8ab1956770db34d06cf7d
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/coq-elpi/default.nix          | 25 ++++++-
 .../coq-modules/hierarchy-builder/default.nix |  5 +-
 .../rocq-modules/rocq-elpi/default.nix        | 68 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 4 files changed, 96 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/rocq-elpi/default.nix

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 5c0f9d2a6e9e..9fe57b01822c 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -3,6 +3,7 @@
   mkCoqDerivation,
   which,
   coq,
+  rocqPackages,
   stdlib,
   version ? null,
   elpi-version ? null,
@@ -34,7 +35,7 @@ derivation = mkCoqDerivation {
   owner = "LPCIC";
   inherit version;
   defaultVersion = lib.switch coq.coq-version [
-    { case = "9.0"; out = "2.4.0"; }
+    { case = "9.0"; out = "2.5.0"; }
     { case = "8.20"; out = "2.2.0"; }
     { case = "8.19"; out = "2.0.1"; }
     { case = "8.18"; out = "2.0.0"; }
@@ -46,6 +47,7 @@ derivation = mkCoqDerivation {
     { case = "8.12"; out = "1.8.3_8.12"; }
     { case = "8.11"; out = "1.6.3_8.11"; }
   ] null;
+  release."2.5.0".sha256 = "sha256-Z5xjO83X/ZoTQlWnVupGXPH3HuJefr57Kv128I0dltg=";
   release."2.4.0".sha256 = "sha256-W2+vVGExLLux8e0nSZESSoMVvrLxhL6dmXkb+JuKiqc=";
   release."2.2.0".sha256 = "sha256-rADEoqTXM7/TyYkUKsmCFfj6fjpWdnZEOK++5oLfC/I=";
   release."2.0.1".sha256 = "sha256-cuoPsEJ+JRLVc9Golt2rJj4P7lKltTrrmQijjoViooc=";
@@ -127,4 +129,23 @@ patched-derivation3 = patched-derivation2.overrideAttrs
         propagatedBuildInputs = o.propagatedBuildInputs ++ [ stdlib ];
       }
   );
-in patched-derivation3
+patched-derivation4 = patched-derivation3.overrideAttrs
+  (
+    o:
+    # this is just a wrapper for rocPackages.bignums for Rocq >= 9.0
+    lib.optionalAttrs (coq.version != null && (coq.version == "dev"
+                       || lib.versions.isGe "9.0" coq.version)) {
+      configurePhase = ''
+        echo no configuration
+      '';
+      buildPhase = ''
+        echo building nothing
+      '';
+      installPhase = ''
+        echo installing nothing
+      '';
+      propagatedBuildInputs = o.propagatedBuildInputs
+        ++ [ rocqPackages.rocq-elpi ];
+    }
+  );
+in patched-derivation4
diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index 270c9a26d337..33105a0f89b3 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkCoqDerivation, coq, coq-elpi, version ? null }:
+{ lib, mkCoqDerivation, coq, stdlib, coq-elpi, version ? null }:
 
 let hb = mkCoqDerivation {
   pname = "hierarchy-builder";
@@ -48,4 +48,7 @@ hb.overrideAttrs (o:
    { installFlags = [ "DESTDIR=$(out)" ] ++ o.installFlags; }
    else
    { installFlags = [ "VFILES=structures.v" ] ++ o.installFlags; })
+  //
+  lib.optionalAttrs (lib.versions.isLe "1.8.1" o.version)
+    { propagatedBuildInputs = o.propagatedBuildInputs ++ [ stdlib ]; }
 )
diff --git a/pkgs/development/rocq-modules/rocq-elpi/default.nix b/pkgs/development/rocq-modules/rocq-elpi/default.nix
new file mode 100644
index 000000000000..738d6a42c9d4
--- /dev/null
+++ b/pkgs/development/rocq-modules/rocq-elpi/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  mkRocqDerivation,
+  which,
+  rocq-core,
+  version ? null,
+  elpi-version ? null,
+}:
+
+let
+default-elpi-version = if elpi-version != null then elpi-version else (
+  lib.switch rocq-core.rocq-version [
+    { case = "9.0"; out = "2.0.7"; }
+  ] { }
+);
+elpi = rocq-core.ocamlPackages.elpi.override { version = default-elpi-version; };
+propagatedBuildInputs_wo_elpi = [
+  rocq-core.ocamlPackages.findlib
+  rocq-core.ocamlPackages.ppx_optcomp
+];
+derivation = mkRocqDerivation {
+  pname = "elpi";
+  repo = "coq-elpi";
+  owner = "LPCIC";
+  inherit version;
+  defaultVersion = lib.switch rocq-core.rocq-version [
+    { case = "9.0"; out = "2.5.0"; }
+  ] null;
+  release."2.5.0".sha256 = "sha256-Z5xjO83X/ZoTQlWnVupGXPH3HuJefr57Kv128I0dltg=";
+  releaseRev = v: "v${v}";
+
+  mlPlugin = true;
+  useDune = true;
+
+  propagatedBuildInputs = propagatedBuildInputs_wo_elpi ++ [ elpi ];
+
+  configurePhase = ''
+    patchShebangs etc/with-rocq-wrap.sh
+    make dune-files || true
+  '';
+
+  buildPhase = ''
+    etc/with-rocq-wrap.sh dune build -p rocq-elpi @install ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+  '';
+
+  installPhase = ''
+    etc/with-rocq-wrap.sh dune install --root . rocq-elpi --prefix=$out --libdir $OCAMLFIND_DESTDIR
+    mkdir $out/lib/coq/
+    mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/${rocq-core.rocq-version}
+  '';
+
+  meta = {
+    description = "Rocq plugin embedding ELPI";
+    maintainers = [ lib.maintainers.cohencyril ];
+    license = lib.licenses.lgpl21Plus;
+  };
+};
+patched-derivation1 = derivation.overrideAttrs
+  (
+    o:
+    lib.optionalAttrs (o ? elpi-version)
+      {
+        propagatedBuildInputs = propagatedBuildInputs_wo_elpi ++ [
+          (rocq-core.ocamlPackages.elpi.override { version = o.elpi-version; })
+        ];
+      }
+  );
+in patched-derivation1
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index ef00e278f132..44a59c87c407 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -14,6 +14,7 @@ let
       mkRocqDerivation = lib.makeOverridable (callPackage ../build-support/rocq {});
 
       bignums = callPackage ../development/rocq-modules/bignums {};
+      rocq-elpi = callPackage ../development/rocq-modules/rocq-elpi {};
       stdlib = callPackage ../development/rocq-modules/stdlib {};
 
       filterPackages = doesFilter: if doesFilter then filterRocqPackages self else self;

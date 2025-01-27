From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add rocqPackages.bignums
Date: Mon, 27 Jan 2025 23:27:37 +0000
Message-ID: <377439.patch.4a7a2bb756bf@nixpkgs.nixlore.dev>
In-Reply-To: <377439@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439/commits/4a7a2bb756bff922199e78b4c898d3ecb5658ea2
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/bignums/default.nix           | 23 +++++++++++--
 .../rocq-modules/bignums/default.nix          | 32 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 3 files changed, 54 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/bignums/default.nix

diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
index 9dd77a802105..453a95e565ea 100644
--- a/pkgs/development/coq-modules/bignums/default.nix
+++ b/pkgs/development/coq-modules/bignums/default.nix
@@ -2,11 +2,12 @@
   lib,
   mkCoqDerivation,
   coq,
+  rocqPackages,
   stdlib,
   version ? null,
 }:
 
-mkCoqDerivation {
+(mkCoqDerivation {
   pname = "bignums";
   owner = "coq";
   inherit version;
@@ -58,4 +59,22 @@ mkCoqDerivation {
   meta = {
     license = lib.licenses.lgpl2;
   };
-}
+}).overrideAttrs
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
+        ++ [ rocqPackages.bignums ];
+    }
+  )
diff --git a/pkgs/development/rocq-modules/bignums/default.nix b/pkgs/development/rocq-modules/bignums/default.nix
new file mode 100644
index 000000000000..b1cecb47a37c
--- /dev/null
+++ b/pkgs/development/rocq-modules/bignums/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  mkRocqDerivation,
+  rocq-core,
+  stdlib,
+  version ? null,
+}:
+
+mkRocqDerivation {
+  pname = "bignums";
+  owner = "coq";
+  inherit version;
+  defaultVersion =
+    with lib.versions;
+    lib.switch rocq-core.rocq-version [
+      {
+        case = range "9.0" "9.0";
+        out = "9.0.0+rocq${rocq-core.rocq-version}";
+      }
+    ] null;
+
+  release."9.0.0+rocq9.0".sha256 = "sha256-ctnwpyNVhryEUA5YEsAImrcJsNMhtBgDSOz+z5Z4R78=";
+  releaseRev = v: "${if lib.versions.isGe "9.0" v then "v" else "V"}${v}";
+
+  mlPlugin = true;
+
+  propagatedBuildInputs = [ stdlib ];
+
+  meta = {
+    license = lib.licenses.lgpl2;
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index c0d533c30d09..ef00e278f132 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -13,6 +13,7 @@ let
         {inherit lib stdenv fetchzip fetchurl; };
       mkRocqDerivation = lib.makeOverridable (callPackage ../build-support/rocq {});
 
+      bignums = callPackage ../development/rocq-modules/bignums {};
       stdlib = callPackage ../development/rocq-modules/stdlib {};
 
       filterPackages = doesFilter: if doesFilter then filterRocqPackages self else self;

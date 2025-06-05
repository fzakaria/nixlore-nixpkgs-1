From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ocamlPackages.smtml: init at 0.7.0
Date: Thu, 05 Jun 2025 16:37:17 +0000
Message-ID: <414281.patch.ee52ead4b40d@nixpkgs.nixlore.dev>
In-Reply-To: <414281@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281/commits/ee52ead4b40de18059207fe4a48555389d7c6282
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ocaml-modules/smtml/default.nix           | 72 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/smtml/default.nix

diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
new file mode 100644
index 000000000000..a949f60c314a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/smtml/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  menhir,
+  bos,
+  cmdliner,
+  dolmen_type,
+  fpath,
+  hc,
+  menhirLib,
+  ocaml_intrinsics,
+  ocaml_intrinsics_kernel,
+  patricia-tree,
+  prelude,
+  scfg,
+  sedlex,
+  yojson,
+  zarith,
+  ounit2,
+}:
+
+buildDunePackage rec {
+  pname = "smtml";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "formalsec";
+    repo = "smtml";
+    tag = "v${version}";
+    hash = "sha256-QxVORnu28mcs54ZEPMxI5Bch/+/gkIfn0bTqrnSKUOw=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    menhir
+  ];
+
+  buildInputs = [
+    bos
+    cmdliner
+    dolmen_type
+    fpath
+    hc
+    menhir
+    menhirLib
+    ocaml_intrinsics
+    ocaml_intrinsics_kernel
+    patricia-tree
+    prelude
+    scfg
+    sedlex
+    yojson
+    zarith
+  ];
+
+  checkInputs = [
+    ounit2
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "SMT solver frontend for OCaml";
+    homepage = "https://formalsec.github.io/smtml/smtml/";
+    downloadPage = "https://github.com/formalsec/smtml";
+    changelog = "https://github.com/formalsec/smtml/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d31304b893bf..1d5dbf51d530 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1952,6 +1952,8 @@ let
 
         slug = callPackage ../development/ocaml-modules/slug { };
 
+        smtml = callPackage ../development/ocaml-modules/smtml { };
+
         sodium = callPackage ../development/ocaml-modules/sodium { };
 
         sosa = callPackage ../development/ocaml-modules/sosa { };

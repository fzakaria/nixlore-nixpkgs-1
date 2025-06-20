From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.smtml: init at 0.7.0
Date: Fri, 20 Jun 2025 21:25:15 +0000
Message-ID: <418547.patch.56248dcf3b66@nixpkgs.nixlore.dev>
In-Reply-To: <418547@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547/commits/56248dcf3b6690e30f47b4d32d6e1a18236a37d2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ocaml-modules/smtml/default.nix           | 76 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/smtml/default.nix

diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
new file mode 100644
index 000000000000..d68add0058e4
--- /dev/null
+++ b/pkgs/development/ocaml-modules/smtml/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  buildDunePackage,
+  ocaml,
+  fetchFromGitHub,
+  menhir,
+  bos,
+  cmdliner,
+  dolmen_type,
+  fpath,
+  hc,
+  menhirLib,
+  # fix eval on legacy ocaml versions
+  ocaml_intrinsics ? null,
+  patricia-tree,
+  prelude,
+  scfg,
+  yojson,
+  z3,
+  zarith,
+  mdx,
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
+  nativeBuildInputs = [
+    menhir
+  ];
+
+  propagatedBuildInputs = [
+    bos
+    cmdliner
+    dolmen_type
+    fpath
+    hc
+    menhirLib
+    ocaml_intrinsics
+    patricia-tree
+    prelude
+    scfg
+    yojson
+    z3
+    zarith
+  ];
+
+  checkInputs = [
+    mdx
+    ounit2
+  ];
+
+  nativeCheckInputs = [
+    mdx.bin
+  ];
+
+  doCheck = !(lib.versions.majorMinor ocaml.version == "5.0" || stdenv.hostPlatform.isDarwin);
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
index 7a2e21f7941a..90459380bbe0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1883,6 +1883,10 @@ let
 
         slug = callPackage ../development/ocaml-modules/slug { };
 
+        smtml = callPackage ../development/ocaml-modules/smtml {
+          mdx = mdx.override { inherit logs; };
+        };
+
         sodium = callPackage ../development/ocaml-modules/sodium { };
 
         sosa = callPackage ../development/ocaml-modules/sosa { };

From: "Yuri Albuquerque" <yuridenommus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.ocamlformat-mlx-lib: init at 0.26.2.0
Date: Sat, 21 Dec 2024 23:05:15 +0000
Message-ID: <367235.patch.b33f01b7cc53@nixpkgs.nixlore.dev>
In-Reply-To: <367235@nixpkgs.nixlore.dev>
References: <367235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367235/commits/b33f01b7cc533fb71fead70fd6ea05789a01053d
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocamlformat-mlx/lib.nix     | 70 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix

diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
new file mode 100644
index 000000000000..7b2f4626b18e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  menhir,
+  alcotest,
+  base,
+  dune-build-info,
+  either,
+  fix,
+  fpath,
+  menhirLib,
+  menhirSdk,
+  ocaml-version,
+  ocamlformat-rpc-lib,
+  ocp-indent,
+  stdio,
+  uuseg,
+  csexp,
+  astring,
+  result,
+  camlp-streams,
+  odoc,
+}:
+buildDunePackage rec {
+  pname = "ocamlformat-mlx-lib";
+  version = "0.26.2.0";
+  minimalOcamlVersion = "4.08";
+
+  src = fetchFromGitHub {
+    owner = "ocaml-mlx";
+    repo = "ocamlformat-mlx";
+    rev = version;
+    hash = "sha256-I9ZP8Ory/CRFbHUCe5NkZKKYMwtL1gl8xw965k5R718=";
+  };
+
+  propagatedBuildInputs = [
+    alcotest
+    base
+    dune-build-info
+    either
+    fix
+    fpath
+    menhirLib
+    menhirSdk
+    ocaml-version
+    ocamlformat-rpc-lib
+    ocp-indent
+    stdio
+    uuseg
+    csexp
+    astring
+    result
+    camlp-streams
+    odoc
+  ];
+
+  nativeBuildInputs = [
+    menhir
+  ];
+
+  meta = {
+    homepage = "https://github.com/ocaml-mlx/ocamlformat-mlx";
+    description = "OCaml .mlx Code Formatter";
+    maintainers = with lib.maintainers; [
+      Denommus
+    ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1eb7e48874fd..990fb8888e77 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1349,6 +1349,10 @@ let
 
     ocamlformat-lib = callPackage ../development/ocaml-modules/ocamlformat/ocamlformat-lib.nix { };
 
+    ocamlformat-mlx = callPackage ../development/ocaml-modules/ocamlformat-mlx/ocamlformat-mlx.nix { };
+
+    ocamlformat-mlx-lib = callPackage ../development/ocaml-modules/ocamlformat-mlx/lib.nix { };
+
     ocamlformat-rpc-lib = callPackage ../development/ocaml-modules/ocamlformat/ocamlformat-rpc-lib.nix { };
 
     ocamlfuse = callPackage ../development/ocaml-modules/ocamlfuse { };

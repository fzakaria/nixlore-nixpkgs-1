From: "Yuri Albuquerque" <yuridenommus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamlmerlin-mlx: init at 0.9
Date: Fri, 03 Jan 2025 13:35:25 +0000
Message-ID: <370601.patch.e3639d2899b4@nixpkgs.nixlore.dev>
In-Reply-To: <370601@nixpkgs.nixlore.dev>
References: <370601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370601/commits/e3639d2899b46e43a2fc95320ea57ccce98d9bc4
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mlx/ocamlmerlin-mlx.nix     | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix

diff --git a/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix b/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix
new file mode 100644
index 000000000000..18e1d5adee7e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  mlx,
+  buildDunePackage,
+  ppxlib,
+  merlin-lib,
+  cppo,
+  csexp,
+  menhir,
+  odoc,
+}:
+buildDunePackage {
+  pname = "ocamlmerlin-mlx";
+
+  inherit (mlx) version src;
+
+  minimalOCamlVersion = "4.14";
+
+  buildInputs = [
+    ppxlib
+    merlin-lib
+    csexp
+    menhir
+    odoc
+  ];
+
+  nativeBuildInputs = [
+    cppo
+  ];
+
+  meta = {
+    description = "Merlin support for MLX OCaml dialect";
+    homepage = "https://github.com/ocaml-mlx/mlx";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.Denommus ];
+    mainProgram = "ocamlmerlin-mlx";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 84d0d4032c01..093a0638c8c7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1371,6 +1371,8 @@ let
 
     ocamline = callPackage ../development/ocaml-modules/ocamline { };
 
+    ocamlmerlin-mlx = callPackage ../development/ocaml-modules/mlx/ocamlmerlin-mlx.nix { };
+
     ocamlmod = callPackage ../development/tools/ocaml/ocamlmod { };
 
     ocamlnet = callPackage ../development/ocaml-modules/ocamlnet { };

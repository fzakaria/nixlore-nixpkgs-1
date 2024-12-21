From: "Yuri Albuquerque" <yuridenommus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.ocamlformat-mlx: init at 0.26.2.0
Date: Sat, 21 Dec 2024 23:05:16 +0000
Message-ID: <367235.patch.b6b5cedf0f50@nixpkgs.nixlore.dev>
In-Reply-To: <367235@nixpkgs.nixlore.dev>
References: <367235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367235/commits/b6b5cedf0f500b4125f50839091c9c8b03ff600b
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocamlformat-mlx/default.nix | 22 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +-
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix

diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
new file mode 100644
index 000000000000..a198a7a36f6b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  cmdliner,
+  odoc,
+  ocamlformat-mlx-lib,
+  re,
+}:
+buildDunePackage rec {
+  pname = "ocamlformat-mlx";
+  minimalOcamlVersion = "4.08";
+
+  inherit (ocamlformat-mlx-lib) version src meta;
+
+  buildInputs = [
+    cmdliner
+    re
+    odoc
+    ocamlformat-mlx-lib
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 990fb8888e77..bdb87c70e090 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1349,7 +1349,7 @@ let
 
     ocamlformat-lib = callPackage ../development/ocaml-modules/ocamlformat/ocamlformat-lib.nix { };
 
-    ocamlformat-mlx = callPackage ../development/ocaml-modules/ocamlformat-mlx/ocamlformat-mlx.nix { };
+    ocamlformat-mlx = callPackage ../development/ocaml-modules/ocamlformat-mlx { };
 
     ocamlformat-mlx-lib = callPackage ../development/ocaml-modules/ocamlformat-mlx/lib.nix { };
 

From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.kdl: init at 0.2.0
Date: Sun, 06 Jul 2025 09:27:49 +0000
Message-ID: <422893.patch.29d17a2b5b6a@nixpkgs.nixlore.dev>
In-Reply-To: <422893@nixpkgs.nixlore.dev>
References: <422893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422893/commits/29d17a2b5b6a0935d14f06aff0d268dc5b362ce1
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/kdl/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/kdl/default.nix

diff --git a/pkgs/development/ocaml-modules/kdl/default.nix b/pkgs/development/ocaml-modules/kdl/default.nix
new file mode 100644
index 000000000000..bd30bc8c8747
--- /dev/null
+++ b/pkgs/development/ocaml-modules/kdl/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+  menhir,
+  menhirLib,
+  ppx_expect,
+  sexplib0,
+  zarith,
+}:
+
+buildDunePackage rec {
+  pname = "kdl";
+  version = "0.2.0";
+
+  minimalOCamlVersion = "4.14";
+
+  nativeBuildInputs = [
+    menhir
+  ];
+
+  propagatedBuildInputs = [
+    menhirLib
+    sexplib0
+  ];
+
+  checkInputs = [
+    ppx_expect
+    zarith
+  ];
+
+  doCheck = true;
+
+  src = fetchFromGitHub {
+    owner = "eilvelia";
+    repo = "ocaml-kdl";
+    tag = "v${version}";
+    hash = "sha256-0MiJe0XbWAlS2NvGxLplsgVfCNaA/7iCMx4+F+6FAtM=";
+  };
+
+  meta = {
+    description = "OCaml implementation of the KDL Document Language v2";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ toastal ];
+    homepage = "https://github.com/eilvelia/ocaml-kdl";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5ccb767f9f93..b77ac0a0ac67 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -968,6 +968,8 @@ let
 
         kdf = callPackage ../development/ocaml-modules/kdf { };
 
+        kdl = callPackage ../development/ocaml-modules/kdl { };
+
         ke = callPackage ../development/ocaml-modules/ke { };
 
         kicadsch = callPackage ../development/ocaml-modules/kicadsch { };

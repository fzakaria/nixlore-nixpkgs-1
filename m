From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.jose: init at 0.10.0
Date: Fri, 02 May 2025 21:43:19 +0000
Message-ID: <403751.patch.e77db905c19a@nixpkgs.nixlore.dev>
In-Reply-To: <403751@nixpkgs.nixlore.dev>
References: <403751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403751/commits/e77db905c19a066eb760c34aa9e30b4f4ff63e71
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/jose/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/jose/default.nix

diff --git a/pkgs/development/ocaml-modules/jose/default.nix b/pkgs/development/ocaml-modules/jose/default.nix
new file mode 100644
index 000000000000..6e6a59e0dbe5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/jose/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  containers,
+  junit_alcotest,
+  astring,
+  base64,
+  x509,
+  yojson,
+  zarith,
+}:
+
+buildDunePackage rec {
+  pname = "jose";
+  version = "0.10.0";
+
+  src = fetchurl {
+    url = "https://github.com/ulrikstrid/ocaml-jose/releases/download/v${version}/${pname}-${version}.tbz";
+    hash = "sha256-F6Odq5JXTkAxdqV3HQusoF+9rvt4BZytslKnsIjJLI8=";
+  };
+
+  propagatedBuildInputs = [
+    astring
+    base64
+    x509
+    yojson
+    zarith
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    containers
+    junit_alcotest
+  ];
+
+  meta = {
+    description = "JOSE specification implementation in OCaml";
+    homepage = "https://github.com/ulrikstrid/ocaml-jose";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      ulrikstrid
+      toastal
+      marijanp
+    ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 55c34edbdfac..268c8b399e34 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1018,6 +1018,8 @@ let
 
         jingoo = callPackage ../development/ocaml-modules/jingoo { };
 
+        jose = callPackage ../development/ocaml-modules/jose { };
+
         js_of_ocaml = callPackage ../development/tools/ocaml/js_of_ocaml { };
 
         js_of_ocaml-compiler = callPackage ../development/tools/ocaml/js_of_ocaml/compiler.nix { };

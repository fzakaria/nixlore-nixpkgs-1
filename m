From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.monolith: init at 20250314
Date: Tue, 18 Mar 2025 20:39:22 +0000
Message-ID: <391075.patch.2ea574a4ea9c@nixpkgs.nixlore.dev>
In-Reply-To: <391075@nixpkgs.nixlore.dev>
References: <391075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391075/commits/2ea574a4ea9c75af642908244a3d8296c76d64fd
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/monolith/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/monolith/default.nix

diff --git a/pkgs/development/ocaml-modules/monolith/default.nix b/pkgs/development/ocaml-modules/monolith/default.nix
new file mode 100644
index 000000000000..a5945600d140
--- /dev/null
+++ b/pkgs/development/ocaml-modules/monolith/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitLab,
+  afl-persistent,
+  pprint,
+  version ? "20250314",
+}:
+
+buildDunePackage {
+  pname = "monolith";
+  inherit version;
+
+  minimalOCamlVersion = "4.12";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.inria.fr";
+    owner = "fpottier";
+    repo = "monolith";
+    tag = version;
+    hash = "sha256-hIB3QSOLARumRgpUroTFUzSreHw7kMikGde+mB28sGM=";
+  };
+
+  propagatedBuildInputs = [
+    afl-persistent
+    pprint
+  ];
+
+  meta = {
+    description = "Facilities for testing an OCaml library";
+    homepage = "https://cambium.inria.fr/~fpottier/monolith/doc/monolith/Monolith/index.html";
+    changelog = "https://gitlab.inria.fr/fpottier/monolith/-/raw/${version}/CHANGES.md";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 70eb4408629b..a7d084561999 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1252,6 +1252,8 @@ let
 
     mmap =  callPackage ../development/ocaml-modules/mmap { };
 
+    monolith = callPackage ../development/ocaml-modules/monolith { };
+
     mopsa = callPackage ../development/ocaml-modules/mopsa { };
 
     morbig = callPackage ../development/ocaml-modules/morbig { };

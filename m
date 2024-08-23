From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ocamlPackages.multicore-bench: init at 0.1.4
Date: Fri, 23 Aug 2024 11:03:50 +0000
Message-ID: <336746.patch.0751eb13b8af@nixpkgs.nixlore.dev>
In-Reply-To: <336746@nixpkgs.nixlore.dev>
References: <336746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336746/commits/0751eb13b8af9cc2f8f4a2d86e9259c3222f0d03
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/multicore-bench/default.nix | 22 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/multicore-bench/default.nix

diff --git a/pkgs/development/ocaml-modules/multicore-bench/default.nix b/pkgs/development/ocaml-modules/multicore-bench/default.nix
new file mode 100644
index 000000000000..5e1d2275e5b6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/multicore-bench/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildDunePackage, fetchurl
+, domain-local-await, mtime, multicore-magic, yojson
+}:
+
+buildDunePackage rec {
+  pname = "multicore-bench";
+  version = "0.1.4";
+
+  src = fetchurl {
+    url = "https://github.com/ocaml-multicore/multicore-bench/releases/download/${version}/multicore-bench-${version}.tbz";
+    hash = "sha256-iCx5QvhYo/e53cW23Sza2as4aez4HeESVvLPF1DW85A=";
+  };
+
+  propagatedBuildInputs = [ domain-local-await mtime multicore-magic yojson ];
+
+  meta = {
+    description = "Framework for writing multicore benchmark executables to run on current-bench";
+    homepage = "https://github.com/ocaml-multicore/multicore-bench";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d7509a7efa9f..c487541fa2e8 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1201,6 +1201,8 @@ let
 
     mtime =  callPackage ../development/ocaml-modules/mtime { };
 
+    multicore-bench =  callPackage ../development/ocaml-modules/multicore-bench { };
+
     multicore-magic =  callPackage ../development/ocaml-modules/multicore-magic { };
 
     multipart-form-data =  callPackage ../development/ocaml-modules/multipart-form-data { };

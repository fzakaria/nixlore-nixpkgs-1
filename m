From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bitwuzla-cxx: init at 0.6.1
Date: Thu, 03 Apr 2025 11:10:49 +0000
Message-ID: <395726.patch.932484b6b706@nixpkgs.nixlore.dev>
In-Reply-To: <395726@nixpkgs.nixlore.dev>
References: <395726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395726/commits/932484b6b7065d36e10c71212b98c5e18bd347ab
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/bitwuzla-cxx/default.nix    | 32 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix

diff --git a/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix b/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
new file mode 100644
index 000000000000..873394f1c01a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  zarith,
+}:
+
+let
+  version = "0.6.1";
+in
+
+buildDunePackage {
+  pname = "bitwuzla-cxx";
+  inherit version;
+
+  minimalOCamlVersion = "4.12";
+
+  src = fetchurl {
+    url = "https://github.com/bitwuzla/ocaml-bitwuzla/releases/download/${version}/bitwuzla-cxx-${version}.tbz";
+    hash = "sha256-QgZy0a4QPVkgiB+lhEw40pE9TeuOOeMowtUb0F+BN6c=";
+  };
+
+  propagatedBuildInputs = [ zarith ];
+
+  meta = {
+    description = "OCaml binding for the SMT solver Bitwuzla C++ API";
+    homepage = "https://bitwuzla.github.io/";
+    changelog = "https://raw.githubusercontent.com/bitwuzla/ocaml-bitwuzla/refs/tags/${version}/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 70752bdc7a55..f25dcb505633 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -116,6 +116,8 @@ let
 
         bitv = callPackage ../development/ocaml-modules/bitv { };
 
+        bitwuzla-cxx = callPackage ../development/ocaml-modules/bitwuzla-cxx { };
+
         bjack = callPackage ../development/ocaml-modules/bjack {
           inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate CoreAudio;
         };

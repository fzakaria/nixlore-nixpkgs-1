From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.pcre2: init at 8.0.3
Date: Fri, 21 Mar 2025 18:21:02 +0000
Message-ID: <391914.patch.628fd0b60f79@nixpkgs.nixlore.dev>
In-Reply-To: <391914@nixpkgs.nixlore.dev>
References: <391914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391914/commits/628fd0b60f796115a3b0fb738d3bf41d5b4d1e84
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/pcre2/default.nix           | 33 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/pcre2/default.nix

diff --git a/pkgs/development/ocaml-modules/pcre2/default.nix b/pkgs/development/ocaml-modules/pcre2/default.nix
new file mode 100644
index 000000000000..ec5277d4bfbe
--- /dev/null
+++ b/pkgs/development/ocaml-modules/pcre2/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+  dune-configurator,
+  pcre2,
+  version ? "8.0.3",
+}:
+
+buildDunePackage {
+  pname = "pcre2";
+  inherit version;
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchFromGitHub {
+    owner = "camlp5";
+    repo = "pcre2-ocaml";
+    tag = version;
+    hash = "sha256-YqzpK4Syh9pP64+bwdSiphdfJdwsWQSaOrpKsoKSWyU=";
+  };
+
+  buildInputs = [ dune-configurator ];
+  propagatedBuildInputs = [ pcre2 ];
+
+  meta = {
+    description = "OCaml bindings to PCRE";
+    homepage = "https://github.com/camlp5/pcre2-ocaml/";
+    changelog = "https://raw.githubusercontent.com/camlp5/pcre2-ocaml/refs/tags/${version}/CHANGES.md";
+    license = lib.licenses.lgpl21Only;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 70eb4408629b..cc94818b3fef 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1544,6 +1544,10 @@ let
 
     pbrt = callPackage ../development/ocaml-modules/pbrt { };
 
+    pcre2 = callPackage ../development/ocaml-modules/pcre2 {
+      inherit (pkgs) pcre2;
+    };
+
     pcap-format = callPackage ../development/ocaml-modules/pcap-format { };
 
     pecu = callPackage ../development/ocaml-modules/pecu { };

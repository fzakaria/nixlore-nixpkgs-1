From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.reanalyze: init at 2.25.1
Date: Mon, 03 Feb 2025 07:10:20 +0000
Message-ID: <379037.patch.a038acc73822@nixpkgs.nixlore.dev>
In-Reply-To: <379037@nixpkgs.nixlore.dev>
References: <379037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379037/commits/a038acc7382284c1039b69dbc677d2c139e14b2b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b55e19d487809110dbcd75e6096d20363870ac0)
---
 .../tools/ocaml/reanalyze/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/reanalyze/default.nix

diff --git a/pkgs/development/tools/ocaml/reanalyze/default.nix b/pkgs/development/tools/ocaml/reanalyze/default.nix
new file mode 100644
index 000000000000..c3fc2a53d0d6
--- /dev/null
+++ b/pkgs/development/tools/ocaml/reanalyze/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  cppo,
+}:
+
+buildDunePackage rec {
+  pname = "reanalyze";
+  version = "2.25.1";
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchFromGitHub {
+    owner = "rescript-lang";
+    repo = "reanalyze";
+    tag = "v${version}";
+    hash = "sha256-cM39Gk4Ko7o/DyhrzgEHilobaB3h91Knltkcv2sglFw=";
+  };
+
+  nativeBuildInputs = [ cppo ];
+
+  meta = {
+    description = "Program analysis for ReScript and OCaml projects";
+    homepage = "https://github.com/rescript-lang/reanalyze/";
+    changelog = "https://github.com/rescript-lang/reanalyze/blob/v${version}/Changes.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f0b3accd5cc7..974dc40483a5 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1651,6 +1651,8 @@ let
       readline = pkgs.readline;
     };
 
+    reanalyze = callPackage ../development/tools/ocaml/reanalyze { };
+
     reason = callPackage ../development/compilers/reason { };
 
     reason-native = lib.recurseIntoAttrs (callPackage ../development/ocaml-modules/reason-native { });

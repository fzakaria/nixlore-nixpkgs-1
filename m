From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.reanalyze: init at 2.25.1
Date: Mon, 27 Jan 2025 12:57:58 +0000
Message-ID: <377298.patch.4c06f4c763e1@nixpkgs.nixlore.dev>
In-Reply-To: <377298@nixpkgs.nixlore.dev>
References: <377298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377298/commits/4c06f4c763e16f111ab95a07783b4b55b863c40b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 9bf25691de76..5af305fb8d7f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1678,6 +1678,8 @@ let
       readline = pkgs.readline;
     };
 
+    reanalyze = callPackage ../development/tools/ocaml/reanalyze { };
+
     reason = callPackage ../development/compilers/reason { };
 
     reason-native = lib.recurseIntoAttrs (callPackage ../development/ocaml-modules/reason-native { });

From: "Tiago Ferreira" <me@tiferrei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feat: add package ocamlPackages.nice_parser
Date: Mon, 17 Feb 2025 14:48:11 +0000
Message-ID: <382843.patch.cf87ad9a97c4@nixpkgs.nixlore.dev>
In-Reply-To: <382843@nixpkgs.nixlore.dev>
References: <382843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382843/commits/cf87ad9a97c4f46b07d0dbac9cf7c5e07ae573ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f4e3a80f9a568b07a9e29d163808e7b34ded25f9)
---
 .../ocaml-modules/nice_parser/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/nice_parser/default.nix

diff --git a/pkgs/development/ocaml-modules/nice_parser/default.nix b/pkgs/development/ocaml-modules/nice_parser/default.nix
new file mode 100644
index 000000000000..bb47fe25eb31
--- /dev/null
+++ b/pkgs/development/ocaml-modules/nice_parser/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  stdio,
+}:
+
+buildDunePackage rec {
+  pname = "nice_parser";
+  version = "1.0.0";
+  minimalOCamlVersion = "4.07";
+
+  src = fetchFromGitHub {
+    owner = "smolkaj";
+    repo = "nice-parser";
+    tag = version;
+    hash = "sha256-h1rqdv19tUH3CsL3OLsTmKir7YCYt4PaW19ymotEvIY=";
+  };
+
+  propagatedBuildInputs = [
+    stdio
+  ];
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Nice parsers without the boilerplate";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.tiferrei ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 974dc40483a5..1af174e611c9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1244,6 +1244,8 @@ let
 
     netchannel = callPackage ../development/ocaml-modules/netchannel { };
 
+    nice_parser = callPackage ../development/ocaml-modules/nice_parser { };
+
     ninja_utils = callPackage ../development/ocaml-modules/ninja_utils { };
 
     nonstd =  callPackage ../development/ocaml-modules/nonstd { };

From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.orbax-checkpoint: 0.11.6 -> 0.11.8
Date: Fri, 07 Mar 2025 00:17:55 +0000
Message-ID: <387763.patch.ba8de40b2133@nixpkgs.nixlore.dev>
In-Reply-To: <387763@nixpkgs.nixlore.dev>
References: <387763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387763/commits/ba8de40b213387e98eea3aee9187b4cb9f2d6ca1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/google/orbax/compare/refs/tags/v0.11.6...v0.11.8

Changelog:
https://github.com/google/orbax/blob/v0.11.8/checkpoint/CHANGELOG.md
---
 .../python-modules/orbax-checkpoint/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index c6b55e5c1b86..a89d762a8ee8 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -34,20 +34,24 @@
 
 buildPythonPackage rec {
   pname = "orbax-checkpoint";
-  version = "0.11.6";
+  version = "0.11.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "orbax";
     tag = "v${version}";
-    hash = "sha256-2bnm9D+ywhploTmtZ+frwf8VuTjczBVN+wqcfe3x77I=";
+    hash = "sha256-h7SXuOhytM9ev0Q53z0UoT9/ShPVlqgFofn7j8gnehM=";
   };
 
   sourceRoot = "${src.name}/checkpoint";
 
   build-system = [ flit-core ];
 
+  pythonRelaxDeps = [
+    "jax"
+  ];
+
   dependencies = [
     absl-py
     etils

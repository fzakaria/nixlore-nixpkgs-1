From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.gradio-pdf: 0.0.19 -> 0.0.22
Date: Mon, 17 Feb 2025 23:21:20 +0000
Message-ID: <382974.patch.78f5404eb7c7@nixpkgs.nixlore.dev>
In-Reply-To: <382974@nixpkgs.nixlore.dev>
References: <382974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382974/commits/78f5404eb7c708b7ce0a6104d2e5ef9e102c393e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gradio-pdf/default.nix       | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gradio-pdf/default.nix b/pkgs/development/python-modules/gradio-pdf/default.nix
index 0bcfd0586459..1b86c84fbef3 100644
--- a/pkgs/development/python-modules/gradio-pdf/default.nix
+++ b/pkgs/development/python-modules/gradio-pdf/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatch-fancy-pypi-readme,
   hatch-requirements-txt,
   hatchling,
@@ -9,15 +9,18 @@
   gradio-client,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "gradio-pdf";
-  version = "0.0.19";
+  version = "0.0.22";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "gradio_pdf";
-    inherit version;
-    hash = "sha256-UVHNyKU2cl/0HZqntnyBOFmgeIJ6UjJejEqKqFIPdoo=";
+  src = fetchFromGitHub {
+    owner = "freddyaboulton";
+    repo = "gradio-pdf";
+    # No source release on Pypi
+    # No tags on GitHub
+    rev = "8833e9cd419d2a5eeff98e3ae8cbe690913bcfce";
+    hash = "sha256-z9rfVnH2qANDp2ukUGSogADbwqQQzCkB7Cp/04UtEpM=";
   };
 
   build-system = [

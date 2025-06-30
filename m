From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.chart-studio: 1.1.0-unstable-2024-07-23 -> 1.1.0-unstable-2025-01-30
Date: Mon, 30 Jun 2025 18:22:36 +0000
Message-ID: <421308.patch.10634a32d75f@nixpkgs.nixlore.dev>
In-Reply-To: <421308@nixpkgs.nixlore.dev>
References: <421308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421308/commits/10634a32d75fc9b03884c3d5e219eabec0ba7f0b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to new dedicated repository, move ref to current HEAD, fix homepage link.
---
 .../python-modules/chart-studio/default.nix    | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
index b850ed89301e..f3659c211250 100644
--- a/pkgs/development/python-modules/chart-studio/default.nix
+++ b/pkgs/development/python-modules/chart-studio/default.nix
@@ -10,22 +10,18 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "chart-studio";
-  version = "1.1.0-unstable-2024-07-23";
+  version = "1.1.0-unstable-2025-01-30";
   pyproject = true;
 
-  # chart-studio was split from plotly
   src = fetchFromGitHub {
     owner = "plotly";
-    repo = "plotly.py";
-    # We use plotly's upstream version as it's the same repo, but chart studio has its own version number.
-    rev = "v5.23.0";
-    hash = "sha256-K1hEs00AGBCe2fgytyPNWqE5M0jU5ESTzynP55kc05Y=";
+    repo = "chart-studio";
+    rev = "44c7c43be0fe7e031ec281c86ee7dae0efa0619e";
+    hash = "sha256-RekcZzUcunIqXOSriW+RvpLdvATQWTeRAiR8LFodfQg=";
   };
 
-  sourceRoot = "${src.name}/packages/python/chart-studio";
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -36,6 +32,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     mock
+    plotly
     pytestCheckHook
   ];
 
@@ -46,12 +43,11 @@ buildPythonPackage rec {
   # most tests talk to a network service, so only run ones that don't do that.
   pytestFlagsArray = [
     "chart_studio/tests/test_core"
-    "chart_studio/tests/test_plot_ly/test_api"
   ];
 
   meta = {
     description = "Utilities for interfacing with Plotly's Chart Studio service";
-    homepage = "https://github.com/plotly/plotly.py/tree/master/packages/python/chart-studio";
+    homepage = "https://github.com/plotly/chart-studio";
     license = with lib.licenses; [ mit ];
     maintainers = [ ];
   };

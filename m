From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.chart-studio: Remove nose dependency
Date: Fri, 26 Jul 2024 19:27:38 +0000
Message-ID: <330248.patch.43e81c18d390@nixpkgs.nixlore.dev>
In-Reply-To: <330248@nixpkgs.nixlore.dev>
References: <330248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330248/commits/43e81c18d390afaa6d399d9160efc759185827af
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chart-studio/default.nix       | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/chart-studio/default.nix b/pkgs/development/python-modules/chart-studio/default.nix
index 69c7cd19cc2a..da3f85f58ddc 100644
--- a/pkgs/development/python-modules/chart-studio/default.nix
+++ b/pkgs/development/python-modules/chart-studio/default.nix
@@ -3,13 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   mock,
-  nose,
   plotly,
   pytest,
   requests,
   retrying,
   setuptools,
   six,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -38,14 +38,19 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     mock
-    nose
+    pytestCheckHook
     pytest
   ];
-  # most tests talk to a service
-  checkPhase = ''
-    HOME=$TMPDIR pytest chart_studio/tests/test_core chart_studio/tests/test_plot_ly/test_api
+  preCheck = ''
+    export HOME=$(mktemp -d)
   '';
 
+  # most tests talk to a network service, so only run ones that don't
+  pytestFlagsArray = [
+    "chart_studio/tests/test_core"
+    "chart_studio/tests/test_plot_ly/test_api"
+  ];
+
   meta = with lib; {
     description = "Utilities for interfacing with Plotly's Chart Studio service";
     homepage = "https://github.com/plotly/plotly.py/tree/master/packages/python/chart-studio";

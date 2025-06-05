From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meraki-cli: modernize, fix cross build
Date: Thu, 05 Jun 2025 06:48:49 +0000
Message-ID: <414154.patch.03246eeb803e@nixpkgs.nixlore.dev>
In-Reply-To: <414154@nixpkgs.nixlore.dev>
References: <414154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414154/commits/03246eeb803ee7c92369b0a7aaabefd9a352742c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/meraki-cli/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
index 30d8dc648c8c..d164234b8eed 100644
--- a/pkgs/tools/admin/meraki-cli/default.nix
+++ b/pkgs/tools/admin/meraki-cli/default.nix
@@ -8,12 +8,13 @@
   buildPythonApplication,
   pytestCheckHook,
   requests-mock,
+  setuptools,
 }:
 
 buildPythonApplication rec {
   pname = "meraki-cli";
   version = "1.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "meraki_cli";
@@ -29,18 +30,19 @@ buildPythonApplication rec {
     "TestUpgrade"
   ];
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     argcomplete
     jinja2
     meraki
     rich
   ];
 
-  nativeBuildInputs = [
-    pytestCheckHook
-  ];
-
   nativeCheckInputs = [
+    pytestCheckHook
     requests-mock
   ];
 

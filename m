From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pypugjs: modernize
Date: Mon, 31 Mar 2025 14:09:33 +0000
Message-ID: <394934.patch.f38c6ad3afb7@nixpkgs.nixlore.dev>
In-Reply-To: <394934@nixpkgs.nixlore.dev>
References: <394934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394934/commits/f38c6ad3afb7542c1d87f7989415c1dfb9c3c745
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypugjs/default.nix          | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypugjs/default.nix b/pkgs/development/python-modules/pypugjs/default.nix
index 316c2ea55a7b..46a40dfe6673 100644
--- a/pkgs/development/python-modules/pypugjs/default.nix
+++ b/pkgs/development/python-modules/pypugjs/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   jinja2,
   mako,
+  poetry-core,
   pyramid,
   pyramid-mako,
   pytestCheckHook,
@@ -16,7 +17,7 @@
 buildPythonPackage rec {
   pname = "pypugjs";
   version = "5.12.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kakulukia";
@@ -25,11 +26,19 @@ buildPythonPackage rec {
     hash = "sha256-JHZzyEilCjpZFIrl5kk1oJ4C/vgQTfVoRRGBK+DuHAE=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
     six
     charset-normalizer
   ];
 
+  pythonRelaxDeps = [
+    "charset-normalizer"
+  ];
+
   nativeCheckInputs = [
     django
     jinja2
@@ -42,6 +51,10 @@ buildPythonPackage rec {
 
   pytestCheckFlags = [ "pypugjs/testsuite" ];
 
+  pythonImportsCheck = [
+    "pypugjs"
+  ];
+
   meta = with lib; {
     description = "PugJS syntax template adapter for Django, Jinja2, Mako and Tornado templates";
     mainProgram = "pypugjs";

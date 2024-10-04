From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] charmcraft: 3.1.2 -> 3.2.1
Date: Fri, 04 Oct 2024 10:33:10 +0000
Message-ID: <346400.patch.41f15a899e33@nixpkgs.nixlore.dev>
In-Reply-To: <346400@nixpkgs.nixlore.dev>
References: <346400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346400/commits/41f15a899e333318ef41ea99b2c001b1107d45e9
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/charmcraft/package.nix | 47 +++++++-------------------
 1 file changed, 12 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
index 3baec2ac9e6a..80c245f74637 100644
--- a/pkgs/by-name/ch/charmcraft/package.nix
+++ b/pkgs/by-name/ch/charmcraft/package.nix
@@ -1,37 +1,14 @@
 {
   lib,
   git,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   nix-update-script,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      pydantic-yaml = super.pydantic-yaml.overridePythonAttrs (old: rec {
-        version = "0.11.2";
-        src = fetchFromGitHub {
-          owner = "NowanIlfideme";
-          repo = "pydantic-yaml";
-          rev = "refs/tags/v${version}";
-          hash = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";
-        };
-        dependencies = with self; [
-          deprecated
-          importlib-metadata
-          pydantic_1
-          ruamel-yaml
-          types-deprecated
-        ];
-      });
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "charmcraft";
-  version = "3.1.2";
+  version = "3.2.1";
 
   pyproject = true;
 
@@ -39,14 +16,14 @@ python.pkgs.buildPythonApplication rec {
     owner = "canonical";
     repo = "charmcraft";
     rev = "refs/tags/${version}";
-    hash = "sha256-Qi2ZtAYgQlKj77QPovcT3RrPwAlEwaFyoJ0MAq4EETE=";
+    hash = "sha256-VqJZP82OIfxPBkayq0ijXDsotgKPbo34RTMuNkLfjls=";
   };
 
   postPatch = ''
     substituteInPlace charmcraft/__init__.py --replace-fail "dev" "${version}"
   '';
 
-  dependencies = with python.pkgs; [
+  dependencies = with python3Packages; [
     craft-application
     craft-cli
     craft-parts
@@ -58,7 +35,7 @@ python.pkgs.buildPythonApplication rec {
     humanize
     jinja2
     jsonschema
-    pydantic_1
+    pydantic
     python-dateutil
     pyyaml
     requests
@@ -69,15 +46,15 @@ python.pkgs.buildPythonApplication rec {
     urllib3
   ];
 
-  build-system = with python.pkgs; [
-    setuptools
-    setuptools-scm
-  ];
+  build-system = with python3Packages; [ setuptools-scm ];
 
-  pythonRelaxDeps = [ "urllib3" ];
+  pythonRelaxDeps = [
+    "urllib3"
+    "craft-application"
+  ];
 
   nativeCheckInputs =
-    with python.pkgs;
+    with python3Packages;
     [
       hypothesis
       pyfakefs

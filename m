From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pydantic-settings: 2.3.4 -> 2.5.2
Date: Sun, 15 Sep 2024 08:12:29 +0000
Message-ID: <342000.patch.3aa28880b840@nixpkgs.nixlore.dev>
In-Reply-To: <342000@nixpkgs.nixlore.dev>
References: <342000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342000/commits/3aa28880b8409db06d45529925db9609b44e37fe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pydantic/pydantic-settings/compare/refs/tags/v2.3.4...v2.5.2

Changelog: https://github.com/pydantic/pydantic-settings/tree/v2.0.3
---
 .../pydantic-settings/default.nix              | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
index 86dd243ac6ae..1092d8d6d5a3 100644
--- a/pkgs/development/python-modules/pydantic-settings/default.nix
+++ b/pkgs/development/python-modules/pydantic-settings/default.nix
@@ -2,10 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+
+  # build-system
   hatchling,
+
+  # pydantic
   pydantic,
   python-dotenv,
+
+  # tests
   pytestCheckHook,
   pytest-examples,
   pytest-mock,
@@ -14,16 +19,14 @@
 let
   self = buildPythonPackage rec {
     pname = "pydantic-settings";
-    version = "2.3.4";
+    version = "2.5.2";
     pyproject = true;
 
-    disabled = pythonOlder "3.8";
-
     src = fetchFromGitHub {
       owner = "pydantic";
       repo = "pydantic-settings";
       rev = "refs/tags/v${version}";
-      hash = "sha256-tLF7LvsXryhbThaNl6koM0bGM8EOaA+aH2fGqzR8GKE=";
+      hash = "sha256-VkvkF7tJfFknYCXz7tq1578ebW79Ovx1tOFO8o8wK/I=";
     };
 
     build-system = [ hatchling ];
@@ -57,10 +60,11 @@ let
       pytest = self.overridePythonAttrs { doCheck = true; };
     };
 
-    meta = with lib; {
+    meta = {
       description = "Settings management using pydantic";
       homepage = "https://github.com/pydantic/pydantic-settings";
-      license = licenses.mit;
+      changelog = "https://github.com/pydantic/pydantic-settings/tree/v${version}";
+      license = lib.licenses.mit;
       broken = lib.versionOlder pydantic.version "2.0.0";
       maintainers = [ ];
     };

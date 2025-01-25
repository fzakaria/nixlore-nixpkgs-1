From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3.pkgs.dataclass-wizard: bring up to current Python packaging conventions
Date: Sat, 25 Jan 2025 19:30:06 +0000
Message-ID: <376785.patch.c7698a5f7046@nixpkgs.nixlore.dev>
In-Reply-To: <376785@nixpkgs.nixlore.dev>
References: <376785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376785/commits/c7698a5f7046debd3cea35f8e7a7542eb33f50eb
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also avoid repeating the list of optional features in `nativeCheckInputs`.
---
 .../dataclass-wizard/default.nix              | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/dataclass-wizard/default.nix b/pkgs/development/python-modules/dataclass-wizard/default.nix
index 21a5ddcee0fa..78ad118b4879 100644
--- a/pkgs/development/python-modules/dataclass-wizard/default.nix
+++ b/pkgs/development/python-modules/dataclass-wizard/default.nix
@@ -6,15 +6,16 @@
   pythonAtLeast,
   pytimeparse,
   pyyaml,
+  setuptools,
+  typing-extensions,
   pytestCheckHook,
   pytest-mock,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "dataclass-wizard";
   version = "0.22.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rnag";
@@ -23,20 +24,18 @@ buildPythonPackage rec {
     hash = "sha256-Ufi4lZc+UkM6NZr4bS2OibpOmMjyiBEoVKxmrqauW50=";
   };
 
-  propagatedBuildInputs = [ ] ++ lib.optionals (pythonOlder "3.9") [ typing-extensions ];
+  build-system = [ setuptools ];
+  dependencies = lib.optional (pythonOlder "3.9") typing-extensions;
 
   optional-dependencies = {
     timedelta = [ pytimeparse ];
     yaml = [ pyyaml ];
   };
 
-  nativeCheckInputs =
-    [
-      pytestCheckHook
-      pytest-mock
-    ]
-    ++ optional-dependencies.timedelta
-    ++ optional-dependencies.yaml;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ] ++ lib.concatLists (lib.attrValues optional-dependencies);
 
   disabledTests =
     [ ]

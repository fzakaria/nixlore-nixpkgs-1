From: "Anton Lydike" <me@antonlydike.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.filecheck: 0.0.24 -> 1.0.2
Date: Mon, 07 Jul 2025 14:50:44 +0000
Message-ID: <423230.patch.d6b0a9a2902f@nixpkgs.nixlore.dev>
In-Reply-To: <423230@nixpkgs.nixlore.dev>
References: <423230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423230/commits/d6b0a9a2902f9067652a80302f2027c943105245
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/filecheck/default.nix      | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/filecheck/default.nix b/pkgs/development/python-modules/filecheck/default.nix
index f0b5e1622af3..c815fc4e6243 100644
--- a/pkgs/development/python-modules/filecheck/default.nix
+++ b/pkgs/development/python-modules/filecheck/default.nix
@@ -2,33 +2,33 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  hatchling,
+  poetry-core,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "filecheck";
-  version = "0.0.24";
-  format = "pyproject";
+  version = "1.0.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "mull-project";
-    repo = "FileCheck.py";
+    owner = "AntonLydike";
+    repo = "filecheck";
     tag = "v${version}";
-    hash = "sha256-VbMlCqGd3MVpj0jEKjSGC2L0s/3e/d53b+2eZcXZneo=";
+    hash = "sha256-73HQ8dGp52+SyuwacthCjSQsA5v3LU49sabI066wuwU=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ poetry-core ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "filecheck" ];
 
   meta = with lib; {
-    changelog = "https://github.com/mull-project/FileCheck.py/releases/tag/v${version}";
-    homepage = "https://github.com/mull-project/FileCheck.py";
+    changelog = "https://github.com/antonlydike/filecheck/releases/tag/v${version}";
+    homepage = "https://github.com/antonlydike/filecheck";
     license = licenses.asl20;
-    description = "Python port of LLVM's FileCheck, flexible pattern matching file verifier";
+    description = "Python-native clone of LLVMs FileCheck tool";
     mainProgram = "filecheck";
     maintainers = with maintainers; [ yorickvp ];
   };

From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] craft-grammar: 1.2.0 -> 2.0.1
Date: Fri, 04 Oct 2024 10:33:01 +0000
Message-ID: <346400.patch.d8971e4915e0@nixpkgs.nixlore.dev>
In-Reply-To: <346400@nixpkgs.nixlore.dev>
References: <346400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346400/commits/d8971e4915e0810bd6b379934c3fbb7920daa11f
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/craft-grammar/default.nix       | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/craft-grammar/default.nix b/pkgs/development/python-modules/craft-grammar/default.nix
index 6b920aaa7a4a..1aeb3c32e10e 100644
--- a/pkgs/development/python-modules/craft-grammar/default.nix
+++ b/pkgs/development/python-modules/craft-grammar/default.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
   nix-update-script,
   overrides,
-  setuptools,
+  setuptools-scm,
   pytestCheckHook,
-  pydantic_1,
+  pydantic,
   pyyaml,
 }:
 
 buildPythonPackage rec {
   pname = "craft-grammar";
-  version = "1.2.0";
+  version = "2.0.1";
 
   pyproject = true;
 
@@ -20,17 +20,17 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-grammar";
     rev = "refs/tags/${version}";
-    hash = "sha256-YQpxgdmUxYLkhAXDLlkLAK6VpjIEycLFY3nsE/M4o2g=";
+    hash = "sha256-xex+7rCXqRegnws470VtVltM49fx7fSHzWDZawRmOdM=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ overrides ];
+  dependencies = [ overrides ];
 
   pythonImportsCheck = [ "craft_grammar" ];
 
   nativeCheckInputs = [
-    pydantic_1
+    pydantic
     pytestCheckHook
     pyyaml
   ];

From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: 2.6.0 -> 2.7.1
Date: Wed, 05 Mar 2025 16:41:12 +0000
Message-ID: <387327.patch.034a3c9835c1@nixpkgs.nixlore.dev>
In-Reply-To: <387327@nixpkgs.nixlore.dev>
References: <387327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387327/commits/034a3c9835c18c7ee8fa756612c295b69311812a
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/0000_openai_1.63.0.patch | 13 -------------
 pkgs/by-name/me/mealie/package.nix              | 17 ++++++++---------
 2 files changed, 8 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/me/mealie/0000_openai_1.63.0.patch

diff --git a/pkgs/by-name/me/mealie/0000_openai_1.63.0.patch b/pkgs/by-name/me/mealie/0000_openai_1.63.0.patch
deleted file mode 100644
index 3d6489dcf2d0..000000000000
--- a/pkgs/by-name/me/mealie/0000_openai_1.63.0.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/mealie/services/openai/openai.py b/mealie/services/openai/openai.py
-index 09c391d5..5d74d930 100644
---- a/mealie/services/openai/openai.py
-+++ b/mealie/services/openai/openai.py
-@@ -7,7 +7,7 @@ from pathlib import Path
- from textwrap import dedent
- 
- from openai import NOT_GIVEN, AsyncOpenAI
--from openai.resources.chat.completions import ChatCompletion
-+from openai.types.chat import ChatCompletion
- from pydantic import BaseModel, field_validator
- 
- from mealie.core.config import get_app_settings
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 5d0c08933aae..29cdd1213523 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -7,15 +7,16 @@
   nixosTests,
   python3Packages,
   writeShellScript,
+  nix-update-script,
 }:
 
 let
-  version = "2.6.0";
+  version = "2.7.1";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-txkHCQ/xTakPXXFki161jNOKwAH9p9z1hCNEEkbqQtM=";
+    hash = "sha256-nN8AuSzxHjIDKc8rGN+O2/vlzkH/A5LAr4aoAlOTLlk=";
   };
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
@@ -55,11 +56,6 @@ pythonpkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = true;
 
-  patches = [
-      # compatibility with openai 1.63.0
-      ./0000_openai_1.63.0.patch
-  ];
-
   dependencies = with pythonpkgs; [
     aiofiles
     alembic
@@ -141,8 +137,11 @@ pythonpkgs.buildPythonApplication rec {
     "tests/unit_tests/test_security.py"
   ];
 
-  passthru.tests = {
-    inherit (nixosTests) mealie;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) mealie;
+    };
   };
 
   meta = with lib; {

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.google-genai: 1.8.0 -> 1.10.0
Date: Wed, 16 Apr 2025 04:49:40 +0000
Message-ID: <399060.patch.30f2c3c851f9@nixpkgs.nixlore.dev>
In-Reply-To: <399060@nixpkgs.nixlore.dev>
References: <399060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399060/commits/30f2c3c851f98ef4ac8c51a6b64a95dc844e5ca3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/python-genai/compare/refs/tags/v1.8.0...v1.10.0

Changelog: https://github.com/googleapis/python-genai/blob/v1.10.0/CHANGELOG.md
---
 .../python-modules/google-genai/default.nix          | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-genai/default.nix b/pkgs/development/python-modules/google-genai/default.nix
index 30ee0e10c21c..387de3df3be9 100644
--- a/pkgs/development/python-modules/google-genai/default.nix
+++ b/pkgs/development/python-modules/google-genai/default.nix
@@ -1,4 +1,5 @@
 {
+  anyio,
   buildPythonPackage,
   fetchFromGitHub,
   google-auth,
@@ -8,27 +9,32 @@
   pytestCheckHook,
   requests,
   setuptools,
+  twine,
   typing-extensions,
   websockets,
 }:
 
 buildPythonPackage rec {
   pname = "google-genai";
-  version = "1.8.0";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-genai";
     tag = "v${version}";
-    hash = "sha256-6toZvocikcGpM0DKqq7/OpYDePt9Q8+WblSUJVXq6lE=";
+    hash = "sha256-sQWzScmp2oVsY+THOyrDzfYeI2yadFqDGdzRhiPPRaA=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    twine
+  ];
 
   pythonRelaxDeps = [ "websockets" ];
 
   dependencies = [
+    anyio
     google-auth
     httpx
     pydantic

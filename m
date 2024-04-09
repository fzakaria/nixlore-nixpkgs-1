From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.google-generativeai: 0.4.1 -> 0.5.0
Date: Tue, 09 Apr 2024 08:20:55 +0000
Message-ID: <302788.patch.367f4a6a8d50@nixpkgs.nixlore.dev>
In-Reply-To: <302788@nixpkgs.nixlore.dev>
References: <302788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302788/commits/367f4a6a8d504c00f6a9623bac9f6b659f64102f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/generative-ai-python/compare/refs/tags/v0.4.1...v0.5.0

Changelog: https://github.com/google/generative-ai-python/releases/tag/v0.5.0
---
 .../google-generativeai/default.nix               | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-generativeai/default.nix b/pkgs/development/python-modules/google-generativeai/default.nix
index dfcc2e06034a..4aa90adbb1f9 100644
--- a/pkgs/development/python-modules/google-generativeai/default.nix
+++ b/pkgs/development/python-modules/google-generativeai/default.nix
@@ -3,11 +3,12 @@
 , fetchFromGitHub
 , google-ai-generativelanguage
 , google-api-core
+, google-api-python-client
 , google-auth
 , protobuf
+, pydantic
 , pythonOlder
 , pythonRelaxDepsHook
-, pydantic
 , setuptools
 , tqdm
 , typing-extensions
@@ -15,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "google-generativeai";
-  version = "0.4.1";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -24,7 +25,7 @@ buildPythonPackage rec {
     owner = "google";
     repo = "generative-ai-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+PRsxwy8Um6wCku9s7h8ERKEhcFsomEYAwYg+vpAGyg=";
+    hash = "sha256-WFkzqsiYADrxVUHClBHY0+oYz2sF52DrVblHT+94QYw=";
   };
 
   pythonRelaxDeps = [
@@ -32,14 +33,18 @@ buildPythonPackage rec {
   ];
 
   build-system = [
-    pythonRelaxDepsHook
     setuptools
   ];
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   dependencies = [
     google-ai-generativelanguage
-    google-auth
     google-api-core
+    google-api-python-client
+    google-auth
     protobuf
     pydantic
     tqdm

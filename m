From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.argilla: 2.6.0 -> 2.8.0
Date: Tue, 20 May 2025 07:26:38 +0000
Message-ID: <408979.patch.811c58b7bff7@nixpkgs.nixlore.dev>
In-Reply-To: <408979@nixpkgs.nixlore.dev>
References: <408979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408979/commits/811c58b7bff72cacfdd8e3e613c0adbaad7a85ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/argilla-io/argilla/releases/tag/v2.8.0
---
 .../python-modules/argilla/default.nix        | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/argilla/default.nix b/pkgs/development/python-modules/argilla/default.nix
index c90adc544109..69ba771631ce 100644
--- a/pkgs/development/python-modules/argilla/default.nix
+++ b/pkgs/development/python-modules/argilla/default.nix
@@ -9,7 +9,6 @@
   buildPythonPackage,
   cleanlab,
   datasets,
-  deprecated,
   elasticsearch8,
   evaluate,
   factory-boy,
@@ -28,9 +27,10 @@
   packaging,
   pandas,
   passlib,
-  setuptools,
+  pdm-backend,
   peft,
   pgmpy,
+  pillow,
   plotly,
   prodict,
   psutil,
@@ -53,6 +53,7 @@
   spacy-transformers,
   spacy,
   sqlalchemy,
+  standardwebhooks,
   tqdm,
   transformers,
   typer,
@@ -67,16 +68,16 @@
 
 buildPythonPackage rec {
   pname = "argilla";
-  version = "2.6.0";
+  version = "2.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "argilla-io";
     repo = "argilla";
     tag = "v${version}";
-    hash = "sha256-2e2AIhrCJoPDn6EnO4IGSd2YNV/iSY39nmzbcHNwtOU=";
+    hash = "sha256-8j7/Gtn4FnAZA3oIV7dLxKwNtigqB7AweHtQ/kzLwm4=";
   };
 
   sourceRoot = "${src.name}/${pname}";
@@ -89,21 +90,23 @@ buildPythonPackage rec {
     "wrapt"
   ];
 
-  build-system = [ setuptools ];
+  build-system = [ pdm-backend ];
 
   dependencies = [
     httpx
-    deprecated
+    datasets
     packaging
     pandas
     pydantic
     wrapt
     numpy
     tqdm
-    backoff
+    pillow
+    huggingface-hub
     monotonic
     rich
     typer
+    standardwebhooks
   ];
 
   optional-dependencies = {
@@ -112,6 +115,7 @@ buildPythonPackage rec {
         aiofiles
         aiosqlite
         alembic
+        backoff
         brotli-asgi
         elasticsearch8
         fastapi
@@ -142,11 +146,9 @@ buildPythonPackage rec {
     ];
     integrations = [
       cleanlab
-      datasets
       evaluate
       faiss
       flyingsquid
-      huggingface-hub
       openai
       peft
       pgmpy

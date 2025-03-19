From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.openai: 1.66.3 -> 1.68.2
Date: Wed, 19 Mar 2025 00:39:30 +0000
Message-ID: <391130.patch.923361458be3@nixpkgs.nixlore.dev>
In-Reply-To: <391130@nixpkgs.nixlore.dev>
References: <391130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391130/commits/923361458be3a9eb0dcb311dd2892bc3d7d2b065
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openai/openai-python/compare/refs/tags/v1.66.3...v1.68.2

Changelog: https://github.com/openai/openai-python/blob/v1.68.2/CHANGELOG.md
---
 .../python-modules/openai/default.nix         | 45 ++++++++++++++-----
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index c1cfc7c22bd6..476638d066ef 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -19,11 +19,17 @@
   tqdm,
   typing-extensions,
 
+  # optional-dependencies (datalib)
   numpy,
   pandas,
   pandas-stubs,
+
+  # optional-dependencies (realtime)
   websockets,
 
+  # optional-dependencies (voice-helpers)
+  sounddevice,
+
   # check deps
   pytestCheckHook,
   dirty-equals,
@@ -32,11 +38,15 @@
   pytest-asyncio,
   pytest-mock,
   respx,
+
+  # optional-dependencies toggle
+  withRealtime ? true,
+  withVoiceHelpers ? true,
 }:
 
 buildPythonPackage rec {
   pname = "openai";
-  version = "1.66.3";
+  version = "1.68.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -45,24 +55,31 @@ buildPythonPackage rec {
     owner = "openai";
     repo = "openai-python";
     tag = "v${version}";
-    hash = "sha256-T9ZW/93ovzJgLEjLgzp/4bPezONxqlYNFpe6U8a7q/A=";
+    hash = "sha256-TA+gr6cFGFlbAUqfgSbLFsoKdSZktPwk6DUfeq99PsM=";
   };
 
+  postPatch = ''substituteInPlace pyproject.toml --replace-fail "hatchling==1.26.3" "hatchling"'';
+
   build-system = [
     hatchling
     hatch-fancy-pypi-readme
   ];
 
-  dependencies = [
-    anyio
-    distro
-    httpx
-    jiter
-    pydantic
-    sniffio
-    tqdm
-    typing-extensions
-  ] ++ optional-dependencies.realtime;
+  dependencies =
+    [
+      anyio
+      distro
+      httpx
+      jiter
+      numpy
+      pydantic
+      sniffio
+      sounddevice
+      tqdm
+      typing-extensions
+    ]
+    ++ lib.optionals withRealtime optional-dependencies.realtime
+    ++ lib.optionals withVoiceHelpers optional-dependencies.voice-helpers;
 
   optional-dependencies = {
     datalib = [
@@ -73,6 +90,10 @@ buildPythonPackage rec {
     realtime = [
       websockets
     ];
+    voice-helpers = [
+      numpy
+      sounddevice
+    ];
   };
 
   pythonImportsCheck = [ "openai" ];

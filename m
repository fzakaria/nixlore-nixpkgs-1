From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.speechrecognition: 3.11.0 -> 3.12.0
Date: Tue, 10 Dec 2024 15:05:10 +0000
Message-ID: <363944.patch.95776b696582@nixpkgs.nixlore.dev>
In-Reply-To: <363944@nixpkgs.nixlore.dev>
References: <363944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363944/commits/95776b69658279f3c50c4c1fbe7a46331ae36de2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Uberi/speech_recognition/releases/tag/3.12.0
---
 .../speechrecognition/default.nix             | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
index d53493b0a992..bc8375c80807 100644
--- a/pkgs/development/python-modules/speechrecognition/default.nix
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -3,13 +3,16 @@
   buildPythonPackage,
   fetchFromGitHub,
   flac,
-  openai,
+  groq,
+  httpx,
   openai-whisper,
+  openai,
   pocketsphinx,
   pyaudio,
   pytestCheckHook,
   pythonOlder,
   requests,
+  respx,
   setuptools,
   soundfile,
   typing-extensions,
@@ -17,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "speechrecognition";
-  version = "3.11.0";
+  version = "3.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +29,7 @@ buildPythonPackage rec {
     owner = "Uberi";
     repo = "speech_recognition";
     rev = "refs/tags/${version}";
-    hash = "sha256-5DZ5QhaYpVtd+AX5OSYD3cM+37Ez0+EL5a+zJ+X/uNg=";
+    hash = "sha256-2yc5hztPBOysHxUQcS76ioCXmqNqjid6QUF4qPlIt24=";
   };
 
   postPatch = ''
@@ -40,15 +43,20 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    pyaudio
-    requests
-    typing-extensions
-  ];
+  dependencies = [ typing-extensions ];
 
   optional-dependencies = {
+    assemblyai = [ requests ];
     audio = [ pyaudio ];
-    whisper-api = [ openai ];
+    groq = [
+      groq
+      httpx
+    ];
+    openai = [
+      httpx
+      openai
+    ];
+    pocketsphinx = [ pocketsphinx ];
     whisper-local = [
       openai-whisper
       soundfile
@@ -56,8 +64,10 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    groq
     pytestCheckHook
     pocketsphinx
+    respx
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "speech_recognition" ];

From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.speechrecognition: add optional dependencies
Date: Wed, 14 Aug 2024 20:28:40 +0000
Message-ID: <334707.patch.07544dd438da@nixpkgs.nixlore.dev>
In-Reply-To: <334707@nixpkgs.nixlore.dev>
References: <334707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334707/commits/07544dd438dab566adaa5d60bc3de20be126e156
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../speechrecognition/default.nix             | 31 +++++++++++--------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
index 9bceb8083e10..ee20791679c0 100644
--- a/pkgs/development/python-modules/speechrecognition/default.nix
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -2,15 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  numpy,
+  flac,
+  openai,
+  openai-whisper,
+  pocketsphinx,
+  pyaudio,
   pytestCheckHook,
   pythonOlder,
-  torch,
   requests,
   setuptools,
   soundfile,
   typing-extensions,
-  flac,
 }:
 
 buildPythonPackage rec {
@@ -39,26 +41,29 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    pyaudio
     requests
     typing-extensions
   ];
 
+  optional-dependencies = {
+    whisper-api = [ openai ];
+    whisper-local = [
+      openai-whisper
+      soundfile
+    ];
+  };
+
   nativeCheckInputs = [
-    numpy
     pytestCheckHook
-    torch
-    soundfile
-  ];
+    pocketsphinx
+  ] ++ optional-dependencies.whisper-local ++ optional-dependencies.whisper-api;
 
   pythonImportsCheck = [ "speech_recognition" ];
 
   disabledTests = [
-    # Test files are missing in source
-    "test_flac"
-    # Attribute error
-    "test_whisper"
-    # PocketSphinx is not available in Nixpkgs
-    "test_sphinx"
+    # Parsed string does not match expected
+    "test_sphinx_keywords"
   ];
 
   meta = with lib; {

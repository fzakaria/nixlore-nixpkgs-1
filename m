From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.speechrecognition: add optional-dependencies
Date: Sun, 20 Oct 2024 15:59:58 +0000
Message-ID: <350043.patch.d16747df5673@nixpkgs.nixlore.dev>
In-Reply-To: <350043@nixpkgs.nixlore.dev>
References: <350043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350043/commits/d16747df5673863733788ee1fab2e1f2c06321e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update disabled
---
 .../development/python-modules/speechrecognition/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
index 547ac9e02628..d53493b0a992 100644
--- a/pkgs/development/python-modules/speechrecognition/default.nix
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   version = "3.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "Uberi";
@@ -47,6 +47,7 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
+    audio = [ pyaudio ];
     whisper-api = [ openai ];
     whisper-local = [
       openai-whisper
@@ -57,7 +58,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pocketsphinx
-  ] ++ optional-dependencies.whisper-local ++ optional-dependencies.whisper-api;
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "speech_recognition" ];
 

From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-ctranslate2: 0.4.5 -> 0.4.6
Date: Wed, 23 Oct 2024 07:16:22 +0000
Message-ID: <350655.patch.3578804d055a@nixpkgs.nixlore.dev>
In-Reply-To: <350655@nixpkgs.nixlore.dev>
References: <350655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350655/commits/3578804d055a8a88f716026b6da654b0dec3118a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Softcatala/whisper-ctranslate2/compare/0.4.5...0.4.6

Changelog: https://github.com/Softcatala/whisper-ctranslate2/releases/tag/0.4.6
---
 .../audio/whisper-ctranslate2/default.nix     | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/audio/whisper-ctranslate2/default.nix b/pkgs/tools/audio/whisper-ctranslate2/default.nix
index b442e25fb215..389d6f0daf0d 100644
--- a/pkgs/tools/audio/whisper-ctranslate2/default.nix
+++ b/pkgs/tools/audio/whisper-ctranslate2/default.nix
@@ -1,28 +1,28 @@
-{ lib
-, python3
-, fetchFromGitHub
-, nix-update-script
+{
+  lib,
+  python3,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
 }:
 let
   pname = "whisper-ctranslate2";
-  version = "0.4.5";
+  version = "0.4.6";
 in
-python3.pkgs.buildPythonApplication {
+python3Packages.buildPythonApplication {
   inherit pname version;
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Softcatala";
     repo = "whisper-ctranslate2";
-    rev = version;
-    hash = "sha256-hnotnEpw+5hVWVKknZHqiBSeDWy9XEjL3ojQD2ZXbAM=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-sIkZIzSGqPbjg9BMkcciGFr024Pd8ohXl/NdbsxhjH0=";
   };
 
-  build-system = [ python3.pkgs.setuptools ];
+  build-system = [ python3Packages.setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     ctranslate2
     faster-whisper
     numpy
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication {
     tqdm
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     nose2
   ];
 
@@ -44,12 +44,12 @@ python3.pkgs.buildPythonApplication {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Whisper command line client compatible with original OpenAI client based on CTranslate2";
     homepage = "https://github.com/Softcatala/whisper-ctranslate2";
     changelog = "https://github.com/Softcatala/whisper-ctranslate2/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ happysalada ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
     mainProgram = "whisper-ctranslate2";
   };
 }

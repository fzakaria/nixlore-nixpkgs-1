From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python311Packages.elevenlabs: use fetchFromGitHub
Date: Mon, 20 May 2024 09:22:49 +0000
Message-ID: <313087.patch.074f982962a4@nixpkgs.nixlore.dev>
In-Reply-To: <313087@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087/commits/074f982962a455758c0879805369e56c8dce7c4e
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elevenlabs/default.nix     | 27 ++++++++++++++++---
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index d14ad4be333b..546cddef699a 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -1,6 +1,16 @@
 { buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
+, ffmpeg
+, httpx
+, ipython
 , lib
+, mpv
+, poetry-core
+, pydantic
+, pytestCheckHook
+, requests
+, typing-extensions
+, websockets
 }:
 
 buildPythonPackage rec {
@@ -8,9 +18,11 @@ buildPythonPackage rec {
   version = "1.2.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-69AoablWAriVaHTdcnmBu0mtFrmjwvWQEZPYOCE2lKo=";
+  src = fetchFromGitHub {
+    owner = "elevenlabs";
+    repo = "elevenlabs-python";
+    rev = "v${version}";
+    hash = "sha256-B91OGFYwXijvqPe4TWjZP+/QcuBVvJxeCWmVQ1s8UEE=";
   };
 
   build-system = [
@@ -29,6 +41,13 @@ buildPythonPackage rec {
   pythonImportsCheck = [
     "elevenlabs"
   ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ffmpeg
+    mpv
+  ];
+
   meta = {
     description = "The official Python API for ElevenLabs Text to Speech.";
     homepage = "https://elevenlabs.io/docs/api-reference/getting-started";

From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python311Packages.elevenlabs: remove nativeCheckInputs
Date: Mon, 20 May 2024 09:22:50 +0000
Message-ID: <313087.patch.6d6b89277823@nixpkgs.nixlore.dev>
In-Reply-To: <313087@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087/commits/6d6b8927782349eee5cdb047eb194f92a0da1c01
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elevenlabs/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index 546cddef699a..bac5ac99680b 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -1,13 +1,10 @@
 { buildPythonPackage
 , fetchFromGitHub
-, ffmpeg
 , httpx
 , ipython
 , lib
-, mpv
 , poetry-core
 , pydantic
-, pytestCheckHook
 , requests
 , typing-extensions
 , websockets
@@ -42,12 +39,6 @@ buildPythonPackage rec {
     "elevenlabs"
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    ffmpeg
-    mpv
-  ];
-
   meta = {
     description = "The official Python API for ElevenLabs Text to Speech.";
     homepage = "https://elevenlabs.io/docs/api-reference/getting-started";

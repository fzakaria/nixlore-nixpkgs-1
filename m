From: "Louis R" <covert8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openai-whipser: Add rocm support flag
Date: Sat, 28 Oct 2023 18:16:03 +0000
Message-ID: <264007.patch.14dc441b27d7@nixpkgs.nixlore.dev>
In-Reply-To: <264007@nixpkgs.nixlore.dev>
References: <264007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264007/commits/14dc441b27d709b79c2fe359279b010fddc2b7a9
X-GitHub-Login: covert8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds rocmSupport flag for torchWithRocm package inclusion.
---
 pkgs/development/python-modules/openai-whisper/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
index 68f692e4c37a..9973be3c1971 100644
--- a/pkgs/development/python-modules/openai-whisper/default.nix
+++ b/pkgs/development/python-modules/openai-whisper/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , substituteAll
 , cudaSupport ? false
+, rocmSupport ? false
 
 # runtime
 , ffmpeg-headless
@@ -50,11 +51,13 @@ buildPythonPackage rec {
     numba
     scipy
     tiktoken
-  ] ++ lib.optionals (!cudaSupport) [
+  ] ++ lib.optionals (!cudaSupport && !rocmSupport) [
     torch
   ] ++ lib.optionals (cudaSupport) [
     openai-triton
     torchWithCuda
+  ] ++ lib.optionals (rocmSupport) ]
+    torchWithRocm
   ];
 
   postPatch = ''

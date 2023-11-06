From: "MayNiklas" <info@niklas-steffen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openai-whisper: 20230918 -> 20231106
Date: Mon, 06 Nov 2023 12:05:52 +0000
Message-ID: <265840.patch.91ff3ed6831e@nixpkgs.nixlore.dev>
In-Reply-To: <265840@nixpkgs.nixlore.dev>
References: <265840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265840/commits/91ff3ed6831ebde6964459132e1cfc0faa1397fc
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openai/whisper/blob/v20231106/CHANGELOG.md
Now builds without the openai-triton postPatch.
---
 .../python-modules/openai-whisper/default.nix     | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
index 68f692e4c37a..4a14e2e4b8e1 100644
--- a/pkgs/development/python-modules/openai-whisper/default.nix
+++ b/pkgs/development/python-modules/openai-whisper/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "whisper";
-  version = "20230918";
+  version = "20231106";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-wBAanFVEIIzTcoX40P9eI26UdEu0SC/xuife/zi2Xho=";
+    hash = "sha256-kpQ3q2dMts6OzEx9qjFp7PZvZ47Se6+nzImqBhExiWw=";
   };
 
   patches = [
@@ -57,17 +57,6 @@ buildPythonPackage rec {
     torchWithCuda
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "tiktoken==0.3.3" "tiktoken>=0.3.3"
-  ''
-  # openai-triton is only needed for CUDA support.
-  # triton needs CUDA to be build.
-  # -> by making it optional, we can build whisper without unfree packages enabled
-  + lib.optionalString (!cudaSupport) ''
-    sed -i '/if sys.platform.startswith("linux") and platform.machine() == "x86_64":/{N;d}' setup.py
-  '';
-
   preCheck = ''
     export HOME=$TMPDIR
   '';

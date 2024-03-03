From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openai-triton-vllm: update for openai-triton v2.2.0
Date: Sun, 03 Mar 2024 11:51:24 +0000
Message-ID: <292996.patch.c855c695be49@nixpkgs.nixlore.dev>
In-Reply-To: <292996@nixpkgs.nixlore.dev>
References: <292996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292996/commits/c855c695be493d9d1a5156529897a05beb698c0e
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openai-triton-llvm/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openai-triton-llvm/package.nix b/pkgs/by-name/op/openai-triton-llvm/package.nix
index 7b6f40662a75..127ed1eaf381 100644
--- a/pkgs/by-name/op/openai-triton-llvm/package.nix
+++ b/pkgs/by-name/op/openai-triton-llvm/package.nix
@@ -45,7 +45,7 @@ let
   isNative = stdenv.hostPlatform == stdenv.buildPlatform;
 in stdenv.mkDerivation (finalAttrs: {
   pname = "openai-triton-llvm";
-  version = "17.0.0-c5dede880d17";
+  version = "18.1.0-5e5a22caf88a";
 
   outputs = [
     "out"
@@ -60,8 +60,8 @@ in stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "llvm-project";
-    rev = "c5dede880d175f7229c9b2923f4753e12702305d";
-    hash = "sha256-v4r3+7XVFK+Dzxt/rErZNJ9REqFO3JmGN4X4vZ+77ew=";
+    rev = "5e5a22caf88ac1ccfa8dc5720295fdeba0ad9372";
+    hash = "sha256-hrpvBgW+Bn2ZPTdVAFCrCPcFH1r1yXsuxToFueJXvNU=";
   };
 
   nativeBuildInputs = [
@@ -74,6 +74,7 @@ in stdenv.mkDerivation (finalAttrs: {
     doxygen
     sphinx
     python3Packages.recommonmark
+    python3Packages.myst-parser
   ];
 
   buildInputs = [

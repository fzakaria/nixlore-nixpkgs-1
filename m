From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openai-whisper-cpp: 1.7.0 -> 1.7.1
Date: Fri, 18 Oct 2024 22:19:58 +0000
Message-ID: <349646.patch.23e1f0c1438b@nixpkgs.nixlore.dev>
In-Reply-To: <349646@nixpkgs.nixlore.dev>
References: <349646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349646/commits/23e1f0c1438b325734f21ed22a7bb941d9fb68a9
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and install whisper-cpp-server. Resolves #349626
---
 pkgs/tools/audio/openai-whisper-cpp/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
index 8d7421eff999..1350a22f3645 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/default.nix
+++ b/pkgs/tools/audio/openai-whisper-cpp/default.nix
@@ -25,13 +25,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "whisper-cpp";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "ggerganov";
     repo = "whisper.cpp";
     rev = "refs/tags/v${finalAttrs.version}" ;
-    hash = "sha256-obAXqqQEs7lkv6v1vl3aN+Vh6wPSYSXXbI6mlee6/QM=";
+    hash = "sha256-EDFUVjud79ZRCzGbOh9L9NcXfN3ikvsqkVSOME9F9oo=";
   };
 
   # The upstream download script tries to download the models to the
@@ -78,7 +78,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     WHISPER_CUBLAS = "1";
   };
 
-  makeFlags = [ "main" "stream" "command" ];
+  makeFlags = [ "main" "stream" "command" "server" ];
 
   installPhase = ''
     runHook preInstall
@@ -87,6 +87,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     cp ./main $out/bin/whisper-cpp
     cp ./stream $out/bin/whisper-cpp-stream
     cp ./command $out/bin/whisper-cpp-command
+    cp ./server $out/bin/whisper-cpp-server
 
     cp models/download-ggml-model.sh $out/bin/whisper-cpp-download-ggml-model
 

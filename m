From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openai-whisper-cpp: make sdl support optional
Date: Mon, 12 Feb 2024 16:48:47 +0000
Message-ID: <288331.patch.1cd5298048f6@nixpkgs.nixlore.dev>
In-Reply-To: <288331@nixpkgs.nixlore.dev>
References: <288331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288331/commits/1cd5298048f6a090386bf504dd48a16aed1a9982
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/openai-whisper-cpp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
index 191aae946e21..bb36cbedabbc 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/default.nix
+++ b/pkgs/tools/audio/openai-whisper-cpp/default.nix
@@ -14,6 +14,8 @@
 , config
 , cudaSupport ? config.cudaSupport
 , cudaPackages ? {}
+
+, withSDL ? true
 }:
 
 let
@@ -50,7 +52,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       autoAddOpenGLRunpathHook
     ]);
 
-  buildInputs = [
+  buildInputs = lib.optionals withSDL [
       SDL2
     ] ++ lib.optionals stdenv.isDarwin [
       Accelerate

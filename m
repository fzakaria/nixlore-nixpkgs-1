From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] whisper-cpp: quote paths
Date: Sat, 15 Feb 2025 19:17:19 +0000
Message-ID: <382394.patch.20b19da25782@nixpkgs.nixlore.dev>
In-Reply-To: <382394@nixpkgs.nixlore.dev>
References: <382394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382394/commits/20b19da257825f31b23dea7a0eb264a504bbf847
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-cpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 59d6c4d09837..55c0d357e5d8 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -156,9 +156,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # Add "whisper-cpp" prefix before every command
     mv -v "$out/bin/"{quantize,whisper-quantize}
 
-    install -v -D -m755 $src/models/download-ggml-model.sh $out/bin/whisper-cpp-download-ggml-model
+    install -v -D -m755 "$src/models/download-ggml-model.sh" "$out/bin/whisper-cpp-download-ggml-model"
 
-    wrapProgram $out/bin/whisper-cpp-download-ggml-model \
+    wrapProgram "$out/bin/whisper-cpp-download-ggml-model" \
       --prefix PATH : ${lib.makeBinPath [ wget ]}
   '';
 
@@ -168,7 +168,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   installCheckPhase = ''
     runHook preInstallCheck
-    $out/bin/whisper-cli --help >/dev/null
+    "$out/bin/whisper-cli" --help >/dev/null
     runHook postInstallCheck
   '';
 

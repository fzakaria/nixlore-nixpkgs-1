From: "Kilgarragh" <tomp.newbern@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] dm-media-converter: replace supplied ffmpeg with ffmpeg from nixpkgs
Date: Wed, 15 Jan 2025 03:03:09 +0000
Message-ID: <373921.patch.756646c3b6e3@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/756646c3b6e335e55a43a563327ee5e90b2fa4b3
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dm-media-converter/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dm-media-converter/package.nix b/pkgs/by-name/dm/dm-media-converter/package.nix
index fe9710cc1624..6b6720dbee84 100644
--- a/pkgs/by-name/dm/dm-media-converter/package.nix
+++ b/pkgs/by-name/dm/dm-media-converter/package.nix
@@ -40,9 +40,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
+    mkdir -p "$out"/bin/bin/x86_64-linux
 
-    mv dmMediaConverter bin --target-directory $out/bin
+    mv dmMediaConverter "$out"/bin
+
+    ln -s "${lib.getExe ffmpeg}" "$out"/bin/bin/x86_64-linux/ffmpeg
+    ln -s "${lib.getExe ffmpeg}" "$out"/bin/bin/x86_64-linux/ffmpeg.mfx
+	  ln -s "${lib.getExe' ffmpeg "ffprobe"}" "$out"/bin/bin/x86_64-linux/ffprobe
 
     runHook postInstall
   '';

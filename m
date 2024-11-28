From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vapoursynth-bestsource: depend on ffmpeg with Little CMS2 support
Date: Thu, 28 Nov 2024 08:28:45 +0000
Message-ID: <359787.patch.635d6d7a4a3d@nixpkgs.nixlore.dev>
In-Reply-To: <359787@nixpkgs.nixlore.dev>
References: <359787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359787/commits/635d6d7a4a3d91ab9189a2f9f9d46f4e099675ab
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vapoursynth/bestsource?tab=readme-ov-file#known-issues-and-limitations
---
 pkgs/by-name/va/vapoursynth-bestsource/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vapoursynth-bestsource/package.nix b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
index 2a79c16d77ef..a2bdd21365d4 100644
--- a/pkgs/by-name/va/vapoursynth-bestsource/package.nix
+++ b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     vapoursynth
-    ffmpeg
+    (ffmpeg.override { withLcms2 = true; })
     xxHash
   ];
 

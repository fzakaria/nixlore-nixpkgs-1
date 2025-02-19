From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Update generic.nix: fetchpatch2 -> fetchpatch
Date: Wed, 19 Feb 2025 02:04:23 +0000
Message-ID: <383233.patch.490a1cb550c9@nixpkgs.nixlore.dev>
In-Reply-To: <383233@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233/commits/490a1cb550c9a09ecd768d1cdc755e20a5f8b182
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 70c97d56cf73..80acd51dbab7 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -30,6 +30,7 @@
 , withFullDeps ? ffmpegVariant == "full"
 
 , fetchgit
+, fetchpatch
 , fetchpatch2
 
   # Feature flags
@@ -473,7 +474,7 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-DbH6ieJwDwTjKOdQ04xvRcSLeeLP2Z2qEmqeo8HsPr4=";
       })
       # Fix https://github.com/NixOS/nixpkgs/issues/383210
-      (fetchpatch2 {
+      (fetchpatch {
         url = "https://github.com/FFmpeg/FFmpeg/commit/099f88b8641dfc299f3896d17d9addc5b9ae7799.patch";
         hash = "sha256-T9wmV1r0IOnV35pii6JkMkHMs3d4v1Ap1/Hd8FPi/pE=";
       })

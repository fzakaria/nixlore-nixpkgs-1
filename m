From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: fix builds that override versions between 6 and 6.1
Date: Sat, 13 Jan 2024 11:15:25 +0000
Message-ID: <280706.patch.fe441fc492d9@nixpkgs.nixlore.dev>
In-Reply-To: <280706@nixpkgs.nixlore.dev>
References: <280706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280706/commits/fe441fc492d95321e663cafbecbb26bae272c4cf
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 8b810120b80b..8bce3b57a493 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -447,7 +447,7 @@ stdenv.mkDerivation (finalAttrs: {
      */
     (enableFeature withAlsa "alsa")
     # FIXME: see if jellyfin-ffmpeg is already on a version >= 6.1 to use enableFeature
-    (optionalString withAribcaption "--enable-libaribcaption")
+    (optionalString (versionAtLeast version "6.1" && withAribcaption) "--enable-libaribcaption")
     (enableFeature withBzlib "bzlib")
     (enableFeature withCelt "libcelt")
     (enableFeature withCuda "cuda")

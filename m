From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] quake3-hires: switch from rec to fixpoint
Date: Fri, 07 Mar 2025 20:30:50 +0000
Message-ID: <388021.patch.11b1c3aec5b0@nixpkgs.nixlore.dev>
In-Reply-To: <388021@nixpkgs.nixlore.dev>
References: <388021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388021/commits/11b1c3aec5b065b3da5ddbfa02a26e230f118313
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake3/content/hires.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/quake3/content/hires.nix b/pkgs/games/quake3/content/hires.nix
index 6e799c46979a..0714a1063cf9 100644
--- a/pkgs/games/quake3/content/hires.nix
+++ b/pkgs/games/quake3/content/hires.nix
@@ -6,7 +6,7 @@
   libarchive,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "quake3hires";
   version = "2020-01-20"; # Unknown version, used the date of web.archive.org capture.
 
@@ -50,16 +50,16 @@ stdenv.mkDerivation rec {
   buildCommand = ''
     mkdir -p $out/baseq3
     install -Dm444 $src/xcsv_bq3hi-res.pk3 $out/baseq3/xcsv_bq3hi-res.pk3
-    install -Dm444 ${extra-pack-resolution} $out/baseq3/pak9hqq37test20181106.pk3
-    install -Dm444 ${quake3-live-sounds} $out/baseq3/quake3-live-sounds.pk3
+    install -Dm444 ${finalAttrs.extra-pack-resolution} $out/baseq3/pak9hqq37test20181106.pk3
+    install -Dm444 ${finalAttrs.quake3-live-sounds} $out/baseq3/quake3-live-sounds.pk3
 
-    bsdunzip ${hd-weapons}
+    bsdunzip ${finalAttrs.hd-weapons}
     install -Dm444 zzczhdwr1.pk3 $out/baseq3/zzczhdwr1.pk3
     # https://github.com/diegoulloao/ioquake3-mac-install takes only the first file, following his lead for now
     # install -Dm444 zzczhdwr2.pk3 $out/baseq3/zzczhdwr2.pk3
     # install -Dm444 zzczhdwr3.pk3 $out/baseq3/zzczhdwr3.pk3
 
-    install -Dm444 ${zpack-weapons} $out/baseq3/zpack-weapons.pk3
+    install -Dm444 ${finalAttrs.zpack-weapons} $out/baseq3/zpack-weapons.pk3
   '';
 
   preferLocalBuild = true;
@@ -70,4 +70,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ rvolosatovs ];
   };
-}
+})

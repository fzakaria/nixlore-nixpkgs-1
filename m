From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audio-recorder: 2.1.3 -> 3.3.4
Date: Tue, 15 Apr 2025 22:01:22 +0000
Message-ID: <399000.patch.1d2790d7e9a6@nixpkgs.nixlore.dev>
In-Reply-To: <399000@nixpkgs.nixlore.dev>
References: <399000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399000/commits/1d2790d7e9a6c612f7e626559c792d7155a1eef2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audio-recorder/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/au/audio-recorder/package.nix b/pkgs/by-name/au/audio-recorder/package.nix
index cd500cc52da8..729c431817ca 100644
--- a/pkgs/by-name/au/audio-recorder/package.nix
+++ b/pkgs/by-name/au/audio-recorder/package.nix
@@ -15,14 +15,14 @@
   libpulseaudio,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "audio-recorder";
-  version = "2.1.3";
+  version = "3.3.4";
 
   src = fetchurl {
-    name = "${pname}-${version}.tar.gz";
-    url = "${meta.homepage}/+archive/ubuntu/ppa/+files/audio-recorder_${version}%7Ebionic.tar.gz";
-    sha256 = "160pnmnmc9zwzyclsci3w1qwlgxkfx1y3x5ck6i587w78570an1r";
+    name = "audio-recorder-${finalAttrs.version}.tar.gz";
+    url = "https://launchpad.net/~audio-recorder/+archive/ubuntu/ppa/+files/audio-recorder_${finalAttrs.version}%7Ejammy.tar.gz";
+    hash = "sha256-RQ8zAT98EdVgdHENX0WDDYGvu7XjoB7f2FPv2JYJqug=";
   };
 
   # https://bugs.launchpad.net/audio-recorder/+bug/1784622
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     ])
     ++ lib.optional pulseaudioSupport libpulseaudio;
 
-  meta = with lib; {
+  meta = {
     description = "Audio recorder for GNOME and Unity Desktops";
     mainProgram = "audio-recorder";
     longDescription = ''
@@ -65,8 +65,8 @@ stdenv.mkDerivation rec {
       formats such as OGG audio, Flac, MP3 and WAV.
     '';
     homepage = "https://launchpad.net/~audio-recorder";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.msteen ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.msteen ];
   };
-}
+})

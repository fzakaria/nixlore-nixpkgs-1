From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rutorrent: modernize
Date: Tue, 07 Jan 2025 17:57:16 +0000
Message-ID: <371869.patch.a73ba752d28e@nixpkgs.nixlore.dev>
In-Reply-To: <371869@nixpkgs.nixlore.dev>
References: <371869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371869/commits/a73ba752d28eba5a8e26380e5b8cfe7bdf14c9cb
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove accidental `;` from `runHook postInstall`
---
 pkgs/by-name/ru/rutorrent/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ru/rutorrent/package.nix b/pkgs/by-name/ru/rutorrent/package.nix
index 774cd0bc3961..6d9b3a0bca61 100644
--- a/pkgs/by-name/ru/rutorrent/package.nix
+++ b/pkgs/by-name/ru/rutorrent/package.nix
@@ -4,28 +4,28 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rutorrent";
   version = "5.1.5";
 
   src = fetchFromGitHub {
     owner = "Novik";
     repo = "ruTorrent";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-si/6iZMipfm18lrwjJvuL+vQco0l+HresUEv2gj1uRw=";
   };
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/
-    cp -r . $out/
-    runHook postInstall;
+    mkdir -p "$out"
+    cp -r . "$out"
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Yet another web front-end for rTorrent";
     homepage = "https://github.com/Novik/ruTorrent";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
   };
-}
+})

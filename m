From: "damccull" <401104+damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] filebot: remove the libmediainfo from the path as it's a library
Date: Sat, 28 Sep 2024 11:05:23 +0000
Message-ID: <345071.patch.75db040a5553@nixpkgs.nixlore.dev>
In-Reply-To: <345071@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071/commits/75db040a5553eef4d9ae73ef5748f127688c864c
X-GitHub-Login: damccull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebot/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
index 0868c2f1eeda..37ed37a72245 100644
--- a/pkgs/by-name/fi/filebot/package.nix
+++ b/pkgs/by-name/fi/filebot/package.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${
         lib.makeBinPath [
           chromaprint
-          libmediainfo
           openjdk17
           p7zip
           unrar
@@ -78,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Expose the binary in bin to make runnable.
     ln -s $out/opt/filebot.sh $out/bin/filebot
 
-    # Delete the built-in libmediainfo so the program has to use the nixpkgs version
+    # Delete the built-in libmediainfo so the program has to use the symlinked nixpkgs version
     rm $out/opt/lib/**/libmediainfo.so
     ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-aarch64/libmediainfo.so
     ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-armv7l/libmediainfo.so

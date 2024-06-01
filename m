From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] briar-desktop: add missing libGL dependency
Date: Sat, 01 Jun 2024 09:03:05 +0000
Message-ID: <316361.patch.8dc9b142d157@nixpkgs.nixlore.dev>
In-Reply-To: <316361@nixpkgs.nixlore.dev>
References: <316361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316361/commits/8dc9b142d157ada29188c62ac9f25290d070246c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/briar-desktop/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
index 5bb220d32246..ad18b1c6a685 100644
--- a/pkgs/by-name/br/briar-desktop/package.nix
+++ b/pkgs/by-name/br/briar-desktop/package.nix
@@ -8,6 +8,7 @@
 , p7zip
 , bash
 , writeScript
+, libGL
 }:
 let
 
@@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
     makeWrapper ${openjdk}/bin/java $out/bin/briar-desktop \
       --add-flags "-jar $out/lib/briar-desktop.jar" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [
-        libnotify
+        libnotify libGL
       ]}"
   '';
 

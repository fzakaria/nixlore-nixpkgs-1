From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] rundeck: remove unnecessary option
Date: Fri, 28 Feb 2025 01:55:43 +0000
Message-ID: <385695.patch.792bdede9b2d@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/792bdede9b2d9ec6df31381a9c262c23cb19186d
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 794dbd79bb30041fcc1b2f03e74880df2456694f)
---
 pkgs/by-name/ru/rundeck/package.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
index 00b6e3bdc93e..88d5d920ed08 100644
--- a/pkgs/by-name/ru/rundeck/package.nix
+++ b/pkgs/by-name/ru/rundeck/package.nix
@@ -30,12 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp $src $out/share/rundeck/rundeck.war
 
     mkdir -p $out/bin
-    # Main rundeck executable
     makeWrapper ${lib.getExe jdk17} $out/bin/rundeck \
-      --set RDECK_BASE "/var/lib/rundeck" \
-      --add-flags "-Xmx4g" \
-      --add-flags "-Drdeck.base=/var/lib/rundeck" \
-      --add-flags "-Drundeck.config.location=/etc/rundeck" \
       --add-flags "-jar $out/share/rundeck/rundeck.war" \
       --prefix PATH : ${
         lib.makeBinPath [
@@ -45,19 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }
 
-    # Installation helper script
-    makeWrapper ${lib.getExe jdk17} $out/bin/rundeck-install \
-      --set RDECK_BASE "/var/lib/rundeck" \
-      --add-flags "-jar $out/share/rundeck/rundeck.war" \
-      --add-flags "--installonly" \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          which
-          coreutils
-          openssh
-        ]
-      }
-
     runHook postInstall
   '';
 

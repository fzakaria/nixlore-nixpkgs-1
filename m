From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runelite: fix desktop entry
Date: Wed, 29 Nov 2023 05:34:10 +0000
Message-ID: <270822.patch.d8fa45fe7f39@nixpkgs.nixlore.dev>
In-Reply-To: <270822@nixpkgs.nixlore.dev>
References: <270822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270822/commits/d8fa45fe7f39c1b9ed617bd64db524ecdb9a2a37
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8cf9ec9b02dfd0949d3a7fd30fd0a84f40944e4c)
---
 pkgs/games/runelite/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
index a4963eb2a9d1..88c27d864cf1 100644
--- a/pkgs/games/runelite/default.nix
+++ b/pkgs/games/runelite/default.nix
@@ -37,10 +37,13 @@ maven.buildMavenPackage rec {
 
   installPhase = ''
     mkdir -p $out/share/icons
+    mkdir -p $out/share/applications
 
     cp target/RuneLite.jar $out/share
     cp appimage/runelite.png $out/share/icons
 
+    ln -s ${desktop}/share/applications/RuneLite.desktop $out/share/applications/RuneLite.desktop
+
     makeWrapper ${jre}/bin/java $out/bin/runelite \
       --prefix LD_LIBRARY_PATH : "${xorg.libXxf86vm}/lib" \
       --add-flags "-jar $out/share/RuneLite.jar"

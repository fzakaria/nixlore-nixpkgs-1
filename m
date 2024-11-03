From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rhino: add tomodachi94 to maintainers
Date: Sun, 03 Nov 2024 00:46:49 +0000
Message-ID: <353254.patch.bb6f5b872d4c@nixpkgs.nixlore.dev>
In-Reply-To: <353254@nixpkgs.nixlore.dev>
References: <353254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353254/commits/bb6f5b872d4c3fb4f9b5e55e3b1c3ebc6000e550
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhino/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rh/rhino/package.nix b/pkgs/by-name/rh/rhino/package.nix
index ef272295e99b..56f63ee9a3f0 100644
--- a/pkgs/by-name/rh/rhino/package.nix
+++ b/pkgs/by-name/rh/rhino/package.nix
@@ -47,9 +47,9 @@ stdenv.mkDerivation rec {
   # FIXME: Install javadoc as well.
   installPhase = ''
     mkdir -p "$out/share/java"
-    cp -v buildGradle/libs/source-${version}.jar buildGradle/libs/rhino-*.jar "$out/share/java/rhino-${version}.jar"
+    cp -v buildGradle/libs/source-${version}.jar buildGradle/libs/rhino-*.jar "$out/share/java"
     # FIXME: Unsure if this should be the desired behavior
-    ln -s "$out/share/java/source-${version}" "$out/share/java/rhino-${version}.jar"
+    ln -s "$out/share/java/source-${version}.jar" "$out/share/java/rhino-${version}.jar"
 
     makeWrapper "${jdk21}/bin/java" "$out/bin/rhino" \
       --add-flags "-jar $out/share/java/rhino-${version}.jar"
@@ -72,5 +72,6 @@ stdenv.mkDerivation rec {
       gpl2Plus
     ];
     platforms = jdk21.meta.platforms;
+    maintainers = with maintainers; [ tomodachi94 ];
   };
 }

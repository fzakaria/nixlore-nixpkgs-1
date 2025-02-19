From: =?utf-8?q?Jo=C3=A3o_Moreira?= <joaomoreira@gmx.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] josm: fix for working on tiling Window managers such as Xmonad
Date: Wed, 19 Feb 2025 02:10:03 +0000
Message-ID: <383235.patch.2907d2f837db@nixpkgs.nixlore.dev>
In-Reply-To: <383235@nixpkgs.nixlore.dev>
References: <383235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383235/commits/2907d2f837dbe155dad687853ddbb2ea2f5f135b
X-GitHub-Login: joaoymoreira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/josm/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
index b44109aa1df8..b0432820a45c 100644
--- a/pkgs/by-name/jo/josm/package.nix
+++ b/pkgs/by-name/jo/josm/package.nix
@@ -47,7 +47,9 @@ stdenv.mkDerivation rec {
       # Add libXxf86vm to path because it is needed by at least Kendzi3D plugin
       makeWrapper ${jre}/bin/java $out/bin/josm \
         --add-flags "${baseJavaOpts} ${extraJavaOpts} -jar $out/share/josm/josm.jar" \
-        --prefix LD_LIBRARY_PATH ":" '${libXxf86vm}/lib'
+        --prefix LD_LIBRARY_PATH ":" '${libXxf86vm}/lib' \
+        --prefix _JAVA_AWT_WM_NONREPARENTING : 1 \
+        --prefix _JAVA_OPTIONS : "-Dawt.useSystemAAFontSettings=on"
     '';
 
   meta = {

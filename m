From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] lbreakouthd: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:41 +0000
Message-ID: <601254.patch.705fe473399c@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/705fe473399c8914709e9fcb503c61e9dd0792ab
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lb/lbreakouthd/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lb/lbreakouthd/package.nix b/pkgs/by-name/lb/lbreakouthd/package.nix
index 66bdb9b47b47..8a66758f11dc 100644
--- a/pkgs/by-name/lb/lbreakouthd/package.nix
+++ b/pkgs/by-name/lb/lbreakouthd/package.nix
@@ -18,14 +18,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RzLDhSugAw/symVolZGsWCyGr0axohsnRkD/xs2PyCY=";
   };
 
+  postPatch = ''
+    # Host sdl2-config, which is not on PATH with strictDeps
+    substituteInPlace configure \
+      --replace-fail '$(sdl2-config' '$(${lib.getExe' (lib.getDev SDL2) "sdl2-config"}'
+  ''
   # On macOS with a case-insensitive filesystem, "sdl.h" shadows <SDL.h>
-  postPatch = lib.optionalString stdenv.buildPlatform.isDarwin ''
+  + lib.optionalString stdenv.buildPlatform.isDarwin ''
     mv src/sdl.h src/lbhd_sdl.h
     for file in src/*.cpp src/*.h; do
       substituteInPlace "$file" --replace-quiet 'sdl.h' 'lbhd_sdl.h'
     done
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL2
     SDL2_image

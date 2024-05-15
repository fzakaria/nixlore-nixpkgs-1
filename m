From: "Jonas Meurer" <jmpunkt@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colobot: remove gcc13 fix
Date: Wed, 15 May 2024 13:05:17 +0000
Message-ID: <311942.patch.cb21b60df1fa@nixpkgs.nixlore.dev>
In-Reply-To: <311942@nixpkgs.nixlore.dev>
References: <311942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311942/commits/cb21b60df1fae4cdbe379d31100e13d7f988918f
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is included in the newest version 0.2.1-alpha.
---
 pkgs/games/colobot/default.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/games/colobot/default.nix b/pkgs/games/colobot/default.nix
index 8ce10380f339..90018acd50d5 100644
--- a/pkgs/games/colobot/default.nix
+++ b/pkgs/games/colobot/default.nix
@@ -18,19 +18,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-3iea2+5xCT0//NAjMHrynZKSoiOSgLTNMUQkRhXuXg8=";
   };
 
-  patches = [
-    # https://github.com/colobot/colobot/pull/1559
-    # gcc13 fixes. remove on next update
-    (fetchpatch {
-      name = "gcc13-fixes.patch";
-      url = "https://github.com/colobot/colobot/commit/d47e26586325ec11425cef5c95fc206dc103dbe2.patch";
-      hash = "sha256-2DmLkyoyiZSW0yeZDSSWFjCEJos25jPHZQi1yuJGFko=";
-      excludes = [
-        "src/object/task/taskgoto.h"
-      ];
-    })
-  ];
-
   nativeBuildInputs = [ cmake xmlstarlet doxygen python3 ];
   buildInputs = [ boost SDL2 SDL2_image SDL2_ttf libpng glew gettext libsndfile libvorbis libogg physfs openal ];
 

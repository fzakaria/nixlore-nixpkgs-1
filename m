From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsw: fix GCC 14 build
Date: Fri, 10 Jan 2025 18:10:14 +0000
Message-ID: <372717.patch.72b0269435c8@nixpkgs.nixlore.dev>
In-Reply-To: <372717@nixpkgs.nixlore.dev>
References: <372717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372717/commits/72b0269435c8a1d52455f8c8fea0078d04365962
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xsw/default.nix     | 15 +++++++++------
 pkgs/applications/misc/xsw/sdl-error.patch | 11 +++++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/misc/xsw/sdl-error.patch

diff --git a/pkgs/applications/misc/xsw/default.nix b/pkgs/applications/misc/xsw/default.nix
index fddaaa1652d7..6d57f49a6a30 100644
--- a/pkgs/applications/misc/xsw/default.nix
+++ b/pkgs/applications/misc/xsw/default.nix
@@ -39,15 +39,18 @@ stdenv.mkDerivation rec {
     SDL_gfx
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString (makeSDLFlags [
-    SDL
-    SDL_image
-    SDL_ttf
-    SDL_gfx
-  ]);
+  env.NIX_CFLAGS_COMPILE =
+    toString (makeSDLFlags [
+      SDL
+      SDL_image
+      SDL_ttf
+      SDL_gfx
+    ])
+    + " -lSDL";
 
   patches = [
     ./parse.patch # Fixes compilation error by avoiding redundant definitions.
+    ./sdl-error.patch # Adds required include for SDL_GetError.
   ];
 
   meta = with lib; {
diff --git a/pkgs/applications/misc/xsw/sdl-error.patch b/pkgs/applications/misc/xsw/sdl-error.patch
new file mode 100644
index 000000000000..83751e3cf5fc
--- /dev/null
+++ b/pkgs/applications/misc/xsw/sdl-error.patch
@@ -0,0 +1,11 @@
+diff --git a/src/presenter.c b/src/presenter.c
+index a082541..74bfbec 100644
+--- a/src/presenter.c
++++ b/src/presenter.c
+@@ -5,5 +5,6 @@
+ #include <stdlib.h>
+ #include "SDL_ttf.h"
++#include <SDL/SDL_error.h>
+ #include "presenter.h"
+ #include "execute.h"
+ #include "list.h"

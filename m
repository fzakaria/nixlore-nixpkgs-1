From: "Sergey Vinokurov" <serg.foo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] SDL: put only SDL-related paths in SDL_LIB_PATH
Date: Thu, 14 Mar 2024 23:25:02 +0000
Message-ID: <296015.patch.cff0adfc1b36@nixpkgs.nixlore.dev>
In-Reply-To: <296015@nixpkgs.nixlore.dev>
References: <296015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296015/commits/cff0adfc1b36fb099cb4ae1d382ece0f6b335e31
X-GitHub-Login: sergv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting everything that has lib/ directory is redundant and bloats
environment for projects with many dependencies.
---
 pkgs/development/libraries/SDL/setup-hook.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/SDL/setup-hook.sh b/pkgs/development/libraries/SDL/setup-hook.sh
index 553e8553a77f..095053a49528 100644
--- a/pkgs/development/libraries/SDL/setup-hook.sh
+++ b/pkgs/development/libraries/SDL/setup-hook.sh
@@ -1,9 +1,9 @@
 addSDLPath () {
   if [ -e "$1/include/SDL" ]; then
     export SDL_PATH="${SDL_PATH-}${SDL_PATH:+ }$1/include/SDL"
-  fi
-  if [ -e "$1/lib" ]; then
-    export SDL_LIB_PATH="${SDL_LIB_PATH-}${SDL_LIB_PATH:+ }-L$1/lib"
+    if [ -e "$1/lib" ]; then
+      export SDL_LIB_PATH="${SDL_LIB_PATH-}${SDL_LIB_PATH:+ }-L$1/lib"
+    fi
   fi
 }
 

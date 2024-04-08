From: "Paul S" <pshirshov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox-x: set --disable-shared configure flags to fix IPX support
Date: Mon, 08 Apr 2024 12:43:22 +0000
Message-ID: <302560.patch.b465a71cf91e@nixpkgs.nixlore.dev>
In-Reply-To: <302560@nixpkgs.nixlore.dev>
References: <302560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302560/commits/b465a71cf91eae9117501612d91d34e639813e94
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #302558
---
 pkgs/applications/emulators/dosbox-x/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
index c499c69e5442..2d9779d72920 100644
--- a/pkgs/applications/emulators/dosbox-x/default.nix
+++ b/pkgs/applications/emulators/dosbox-x/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Tests for SDL_net.h for modem & IPX support, not automatically picked up due to being in SDL2 subdirectory
   env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL2_net}/include/SDL2";
 
-  configureFlags = [ "--enable-sdl2" ];
+  configureFlags = [ "--enable-sdl2" "--disable-shared" ];
 
   enableParallelBuilding = true;
 

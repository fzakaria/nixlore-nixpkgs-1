From: "Qiming Chu" <cchuqiming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-ttf: 3.2.0 -> 3.2.2
Date: Thu, 08 May 2025 13:55:19 +0000
Message-ID: <405253.patch.1c61ae26c25b@nixpkgs.nixlore.dev>
In-Reply-To: <405253@nixpkgs.nixlore.dev>
References: <405253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405253/commits/1c61ae26c25bec2d96462fd8ea0bd6fa57f75899
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Qiming Chu <cchuqiming@gmail.com>
---
 pkgs/by-name/sd/sdl3-ttf/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
index 917ac3c13753..d38950ab2252 100644
--- a/pkgs/by-name/sd/sdl3-ttf/package.nix
+++ b/pkgs/by-name/sd/sdl3-ttf/package.nix
@@ -16,23 +16,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3-ttf";
-  version = "3.2.0";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_ttf";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-eq7yWw7PWIeXWjuNHaQUiV+x0qng4FJNscsYRALK40I=";
+    hash = "sha256-g7LfLxs7yr7bezQWPWn8arNuPxCfYLCO4kzXmLRUUSY=";
   };
 
-  # fix CMake path handling (remove on next update)
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/libsdl-org/SDL_ttf/commit/ad2ffa825d4535ddfb57861a7e33dff4a9bc6a94.patch?full_index=1";
-      hash = "sha256-emf7UnfB6Rl1+R74lsoIvm9ezDZtjHUS/t4k/RxbaYg=";
-    })
-  ];
-
   strictDeps = true;
   doCheck = true;
 

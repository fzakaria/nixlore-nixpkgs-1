From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chickenPackages.chickenEggs.sdl2-ttf: fix build on linux
Date: Tue, 24 Oct 2023 13:02:12 +0000
Message-ID: <263137.patch.291a3c4a4712@nixpkgs.nixlore.dev>
In-Reply-To: <263137@nixpkgs.nixlore.dev>
References: <263137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263137/commits/291a3c4a4712ec9f46169b8341ae611f2333aa44
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change needed since the enablement of `strictDeps = true`.
---
 pkgs/development/compilers/chicken/5/overrides.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index bbe2bdb31bc2..89737e94f489 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -77,7 +77,10 @@ in
     ((addToPropagatedBuildInputsWithPkgConfig pkgs.SDL2_image old) //
       # needed for sdl2-config to be in PATH
       (addToNativeBuildInputs pkgs.SDL2 old));
-  sdl2-ttf = addToBuildInputs pkgs.SDL2_ttf;
+  sdl2-ttf = old:
+    ((addToPropagatedBuildInputsWithPkgConfig pkgs.SDL2_ttf old) //
+      # needed for sdl2-config to be in PATH
+      (addToNativeBuildInputs pkgs.SDL2 old));
   soil = addToPropagatedBuildInputsWithPkgConfig pkgs.libepoxy;
   sqlite3 = addToBuildInputs pkgs.sqlite;
   stemmer = old:

From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chickenPackages.chickenEggs.sdl2-image: fix build on linux
Date: Tue, 24 Oct 2023 13:02:11 +0000
Message-ID: <263137.patch.24e19542cfd8@nixpkgs.nixlore.dev>
In-Reply-To: <263137@nixpkgs.nixlore.dev>
References: <263137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263137/commits/24e19542cfd8f7b71a0a975c7b371676c3bdc1ab
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change needed since the enablement of `strictDeps = true`.
---
 pkgs/development/compilers/chicken/5/overrides.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index e1a5d5683ed5..bbe2bdb31bc2 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -73,7 +73,10 @@ in
     ((addToPropagatedBuildInputsWithPkgConfig pkgs.SDL2 old) //
       # needed for sdl2-config to be in PATH
       (addToNativeBuildInputs pkgs.SDL2 old));
-  sdl2-image = addToBuildInputs pkgs.SDL2_image;
+  sdl2-image = old:
+    ((addToPropagatedBuildInputsWithPkgConfig pkgs.SDL2_image old) //
+      # needed for sdl2-config to be in PATH
+      (addToNativeBuildInputs pkgs.SDL2 old));
   sdl2-ttf = addToBuildInputs pkgs.SDL2_ttf;
   soil = addToPropagatedBuildInputsWithPkgConfig pkgs.libepoxy;
   sqlite3 = addToBuildInputs pkgs.sqlite;

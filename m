From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-node-client: build all workspaces
Date: Fri, 07 Feb 2025 07:20:34 +0000
Message-ID: <380018.patch.41aac7546e64@nixpkgs.nixlore.dev>
In-Reply-To: <380018@nixpkgs.nixlore.dev>
References: <380018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380018/commits/41aac7546e648375f70382d56f8166269e6a753a
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-node-client/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
index 0e717493a958..d4113c263141 100644
--- a/pkgs/by-name/ne/neovim-node-client/package.nix
+++ b/pkgs/by-name/ne/neovim-node-client/package.nix
@@ -20,12 +20,11 @@ buildNpmPackage rec {
     inherit src;
     hash = "sha256-VYoJAi1RzVf5ObjuGmnuiA/1WYBWC+qYPdfWF98+oGw=";
   };
-  npmWorkspace = "packages/neovim";
 
-  postInstall = ''
-    mkdir -p $out/bin
-    # Overwrite the unwanted wrapper created by buildNpmPackage
-    ln -sf $out/lib/node_modules/neovim/bin/cli.js $out/bin/neovim-node-host
+  buildPhase = ''
+    runHook preBuild
+    npm run build
+    runHook postBuild
   '';
 
   meta = {

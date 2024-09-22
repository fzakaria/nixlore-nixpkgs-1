From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] podman-desktop: don't disable signing for electron config
Date: Sun, 22 Sep 2024 04:44:58 +0000
Message-ID: <343648.patch.2ec2f2a6eea8@nixpkgs.nixlore.dev>
In-Reply-To: <343648@nixpkgs.nixlore.dev>
References: <343648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343648/commits/2ec2f2a6eea879bcea296bb902e412d9c881b985
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in podman-desktop 1.13.0 and is no longer needed.
---
 pkgs/applications/virtualization/podman-desktop/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
index 964a485845c4..b9802ad2d4d3 100644
--- a/pkgs/applications/virtualization/podman-desktop/default.nix
+++ b/pkgs/applications/virtualization/podman-desktop/default.nix
@@ -59,11 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     cp -r ${electron.dist} electron-dist
     chmod -R u+w electron-dist
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Disable code signing during build on macOS.
-    export CSC_IDENTITY_AUTO_DISCOVERY=false
-    sed -i "/afterSign/d" .electron-builder.config.cjs
-  '' + ''
+
     pnpm build
     ./node_modules/.bin/electron-builder \
       --dir \

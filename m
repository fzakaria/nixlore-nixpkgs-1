From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-cli: fix broken symlink
Date: Mon, 10 Feb 2025 02:29:18 +0000
Message-ID: <380796.patch.e3f4510f63e8@nixpkgs.nixlore.dev>
In-Reply-To: <380796@nixpkgs.nixlore.dev>
References: <380796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380796/commits/e3f4510f63e840d7541bdcd0b83c230653f356b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, the build failed with

    ERROR: noBrokenSymlinks: the symlink /nix/store/wgqby3gmmfld3ywkdmcpcmprzj64lk0p-immich-cli-2.2.48/node_modules/@oazapfts points to a missing target /nix/store/wgqby3gmmfld3ywkdmcpcmprzj64lk0p-immich-cli-2.2.48/node_modules/node_modules/@immich/sdk/node_modules/@oazapfts
---
 pkgs/by-name/im/immich/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 06839ba36e60..50cdafbc71a3 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -115,8 +115,6 @@ let
     preBuild = ''
       rm node_modules/@immich/sdk
       ln -s ${openapi} node_modules/@immich/sdk
-      # Rollup does not find the dependency otherwise
-      ln -s node_modules/@immich/sdk/node_modules/@oazapfts node_modules/
     '';
 
     installPhase = ''

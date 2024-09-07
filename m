From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome-flashback: Fix mkSystemdTargetForWm eval
Date: Sat, 07 Sep 2024 08:42:33 +0000
Message-ID: <340274.patch.bb75c6449c14@nixpkgs.nixlore.dev>
In-Reply-To: <340274@nixpkgs.nixlore.dev>
References: <340274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340274/commits/bb75c6449c14df916e0506e0f02c86f55f8327b2
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes "attribute 'gnome-flashback' missing".
---
 pkgs/by-name/gn/gnome-flashback/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-flashback/package.nix b/pkgs/by-name/gn/gnome-flashback/package.nix
index cfd2913d356b..d8dae346f057 100644
--- a/pkgs/by-name/gn/gnome-flashback/package.nix
+++ b/pkgs/by-name/gn/gnome-flashback/package.nix
@@ -202,7 +202,7 @@ stdenv.mkDerivation (finalAttrs: {
       }:
       runCommand "gnome-flashback-${wmName}.target" { } ''
         mkdir -p $out/lib/systemd/user
-        cp -r "${finalAttrs.gnome-flashback}/lib/systemd/user/gnome-session@gnome-flashback-metacity.target.d" \
+        cp -r "${finalAttrs.finalPackage}/lib/systemd/user/gnome-session@gnome-flashback-metacity.target.d" \
           "$out/lib/systemd/user/gnome-session@gnome-flashback-${wmName}.target.d"
       '';
 

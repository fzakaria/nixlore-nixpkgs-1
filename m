From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] venta: fix broken symlink to marwaita
Date: Sun, 09 Feb 2025 19:42:26 +0000
Message-ID: <380706.patch.a457935bb3fa@nixpkgs.nixlore.dev>
In-Reply-To: <380706@nixpkgs.nixlore.dev>
References: <380706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380706/commits/a457935bb3fac8bec9c015c6985e3d9cff8b15f5
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `venta` theme package contained a broken symlink to
"../../Marwaita/plank" in "$out/share/themes/Venta/plank/plank".
From the perspective of an FHS-compatible directory structure,
this symlink certainly wants to point
to "/share/themes/Marwaita/plank".
So redirecting this symlink to point to that position
inside the `marwaita` theme package is the right thing to do.

The commit at hand thereby also fixes the `venta` package,
as dangling symlinks are no longer tolerated
due to the new `no-broken-symlinks` setup hook introduced
in commit aa1405b6e792e6cb110c46a732ae53e445fc0eaf .
---
 pkgs/by-name/ve/venta/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ve/venta/package.nix b/pkgs/by-name/ve/venta/package.nix
index 733f0aacac59..49d628894f11 100644
--- a/pkgs/by-name/ve/venta/package.nix
+++ b/pkgs/by-name/ve/venta/package.nix
@@ -6,6 +6,7 @@
   gtk-engine-murrine,
   gtk_engines,
   librsvg,
+  marwaita,
 }:
 
 stdenv.mkDerivation rec {
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
     mkdir -p $out/share/themes
     cp -a Venta* $out/share/themes
+    ln -sfT ${marwaita}/share/themes/Marwaita/plank $out/share/themes/Venta/plank/plank
     runHook postInstall
   '';
 

From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nexusmods-app: `convert` is deprecated, use `magick`
Date: Wed, 22 Jan 2025 13:05:42 +0000
Message-ID: <375824.patch.6deb037f39c1@nixpkgs.nixlore.dev>
In-Reply-To: <375824@nixpkgs.nixlore.dev>
References: <375824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375824/commits/6deb037f39c1252eb7ce88aa2c0666edc40074fd
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves the following warning during the install phase:

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"
---
 pkgs/by-name/ne/nexusmods-app/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index f175b8e97798..fc6fdcf620f1 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -97,7 +97,7 @@ buildDotnetModule (finalAttrs: {
       size=''${i}x''${i}
       dir=$out/share/icons/hicolor/$size/apps
       mkdir -p $dir
-      convert -background none -resize $size $icon $dir/com.nexusmods.app.png
+      magick -background none $icon -resize $size $dir/com.nexusmods.app.png
     done
   '';
 

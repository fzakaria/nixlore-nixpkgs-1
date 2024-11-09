From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] cosmic-edit: remove obsolete libXrandr input
Date: Sat, 09 Nov 2024 20:49:38 +0000
Message-ID: <354847.patch.86d824132693@nixpkgs.nixlore.dev>
In-Reply-To: <354847@nixpkgs.nixlore.dev>
References: <354847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354847/commits/86d824132693b6d3b76e684dc74897bd60cc8e7e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libXrandr has not been required since winit 0.30.0[1]
(cosmic-edit 1.0.0-alpha.3).

Tested that it still starts on X11.

[1]: https://github.com/rust-windowing/winit/commit/bb9b629bc34c6db8fa1ebda24a03ce0ddbc1d51e
---
 pkgs/by-name/co/cosmic-edit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
index 54f87b464600..a644a3212f59 100644
--- a/pkgs/by-name/co/cosmic-edit/package.nix
+++ b/pkgs/by-name/co/cosmic-edit/package.nix
@@ -97,7 +97,7 @@ rustPlatform.buildRustPackage rec {
     wrapProgram "$out/bin/cosmic-edit" \
       --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
-        xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrandr vulkan-loader libxkbcommon wayland
+        xorg.libX11 xorg.libXcursor xorg.libXi vulkan-loader libxkbcommon wayland
       ]}
   '';
 

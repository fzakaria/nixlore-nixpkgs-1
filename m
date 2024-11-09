From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] alacritty: remove obsolete libXrandr input
Date: Sat, 09 Nov 2024 20:49:42 +0000
Message-ID: <354847.patch.e70954dca60d@nixpkgs.nixlore.dev>
In-Reply-To: <354847@nixpkgs.nixlore.dev>
References: <354847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354847/commits/e70954dca60d3f3905ec54fe0536a7bb35f1cd66
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libXrandr has not been required since winit 0.30.0[1]
(alacritty 0.14.0).

Tested that it still starts on X11.

[1]: https://github.com/rust-windowing/winit/commit/bb9b629bc34c6db8fa1ebda24a03ce0ddbc1d51e
---
 pkgs/by-name/al/alacritty/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index c511619c276c..ff9e28c27b7b 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -33,7 +33,6 @@ let
     xorg.libX11
     xorg.libXcursor
     xorg.libXi
-    xorg.libXrandr
     xorg.libXxf86vm
     xorg.libxcb
     libxkbcommon

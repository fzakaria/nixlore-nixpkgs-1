From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ruffle: remove obsolete libXrandr input
Date: Sat, 09 Nov 2024 20:49:41 +0000
Message-ID: <354847.patch.0120ed5ea9f1@nixpkgs.nixlore.dev>
In-Reply-To: <354847@nixpkgs.nixlore.dev>
References: <354847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354847/commits/0120ed5ea9f11c63bb606b2b2b2286b50c7b5d24
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libXrandr has not been required since winit 0.30.0[1]
(ruffle nightly-2024-09-12).

Tested that it still starts on X11.

[1]: https://github.com/rust-windowing/winit/commit/bb9b629bc34c6db8fa1ebda24a03ce0ddbc1d51e
---
 pkgs/by-name/ru/ruffle/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 55b2ce67fc9b..86586f05e590 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -57,7 +57,6 @@ rustPlatform.buildRustPackage {
       wayland
       xorg.libX11
       xorg.libXcursor
-      xorg.libXrandr
       xorg.libXi
       xorg.libxcb
       xorg.libXrender

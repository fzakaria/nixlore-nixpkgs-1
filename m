From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] cosmic-term: remove obsolete libXrandr input
Date: Sat, 09 Nov 2024 20:49:39 +0000
Message-ID: <354847.patch.68d10c6cc3bb@nixpkgs.nixlore.dev>
In-Reply-To: <354847@nixpkgs.nixlore.dev>
References: <354847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354847/commits/68d10c6cc3bb2ec7a58f7d10c51059c42dbf7db0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libXrandr has not been required since winit 0.30.0[1]
(cosmic-term 1.0.0-alpha.3).

Tested that it still starts on X11.

[1]: https://github.com/rust-windowing/winit/commit/bb9b629bc34c6db8fa1ebda24a03ce0ddbc1d51e
---
 pkgs/by-name/co/cosmic-term/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index cfe98f4288fd..396dff2a7460 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -104,7 +104,6 @@ rustPlatform.buildRustPackage rec {
         xorg.libX11
         xorg.libXcursor
         xorg.libXi
-        xorg.libXrandr
       ]}
   '';
 

From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] cosmic-comp: remove obsolete libXrandr input
Date: Sat, 09 Nov 2024 20:49:37 +0000
Message-ID: <354847.patch.d91e9dd0faa5@nixpkgs.nixlore.dev>
In-Reply-To: <354847@nixpkgs.nixlore.dev>
References: <354847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354847/commits/d91e9dd0faa5b7a43f4f00558426cf42d8b0742e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libXrandr has not been required since winit 0.30.0[1]
(cosmic-comp 1.0.0-alpha.1).

Tested that it still starts on X11.

[1]: https://github.com/rust-windowing/winit/commit/bb9b629bc34c6db8fa1ebda24a03ce0ddbc1d51e
---
 pkgs/by-name/co/cosmic-comp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index 09e457dc8557..34870270672a 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -90,7 +90,7 @@ rustPlatform.buildRustPackage rec {
   # be the common case, so just make them available, don't link them.
   postInstall = ''
     wrapProgramArgs=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
-        xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrandr
+        xorg.libX11 xorg.libXcursor xorg.libXi
     ]})
   '' + lib.optionalString useXWayland ''
     wrapProgramArgs+=(--prefix PATH : ${lib.makeBinPath [ xwayland ]})

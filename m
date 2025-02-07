From: "moni-dz" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contour: fix malformed symlink on darwin
Date: Fri, 07 Feb 2025 22:50:31 +0000
Message-ID: <380218.patch.25bacc19308e@nixpkgs.nixlore.dev>
In-Reply-To: <380218@nixpkgs.nixlore.dev>
References: <380218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380218/commits/25bacc19308e30380bd5c2ff4c135ce6acc735dd
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contour/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index 779144322f25..4d870b6d7af6 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation (final: {
       installShellCompletion --fish $out/contour.app/Contents/Resources/shell-integration/shell-integration.fish
       cp -r $out/contour.app/Contents/Resources/terminfo $terminfo/share
       mv $out/contour.app $out/Applications
-      ln -s $out/bin $out/Applications/contour.app/Contents/MacOS
+      ln -s $out/Applications/contour.app/Contents/MacOS/contour $out/bin/contour
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       mv $out/share/terminfo $terminfo/share/

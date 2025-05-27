From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contour: remove shell integration scripts
Date: Tue, 27 May 2025 17:47:01 +0000
Message-ID: <411471.patch.068806f7ab60@nixpkgs.nixlore.dev>
In-Reply-To: <411471@nixpkgs.nixlore.dev>
References: <411471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411471/commits/068806f7ab60c57a837dd8a479d8420ce890da52
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These scripts can be generated using `contour generate integration`
command, and they are not shell completion.
---
 pkgs/by-name/co/contour/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index d26ce03f12da..5346ab80d3ff 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -85,19 +85,16 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir $out/Applications
-      installShellCompletion --zsh $out/contour.app/Contents/Resources/shell-integration/shell-integration.zsh
-      installShellCompletion --fish $out/contour.app/Contents/Resources/shell-integration/shell-integration.fish
       cp -r $out/contour.app/Contents/Resources/terminfo $terminfo/share
       mv $out/contour.app $out/Applications
       ln -s $out/bin $out/Applications/contour.app/Contents/MacOS
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       mv $out/share/terminfo $terminfo/share/
-      installShellCompletion --zsh $out/share/contour/shell-integration/shell-integration.zsh
-      installShellCompletion --fish $out/share/contour/shell-integration/shell-integration.fish
     ''
     + ''
       echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
+      rm -r $out/share/contour
     '';
 
   passthru.tests.test = nixosTests.terminal-emulators.contour;

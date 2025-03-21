From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] restic: make completion generation platform-dependant
Date: Fri, 21 Mar 2025 21:29:37 +0000
Message-ID: <391952.patch.094728aa303a@nixpkgs.nixlore.dev>
In-Reply-To: <391952@nixpkgs.nixlore.dev>
References: <391952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391952/commits/094728aa303a8e572a4ce740b41c8d6c1da20891
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
index 9b270b8cc8c0..bf8f1b330779 100644
--- a/pkgs/by-name/re/restic/package.nix
+++ b/pkgs/by-name/re/restic/package.nix
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/restic --prefix PATH : '${rclone}/bin'
   ''
-  + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     $out/bin/restic generate \
       --bash-completion restic.bash \
       --fish-completion restic.fish \

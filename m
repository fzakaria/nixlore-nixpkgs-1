From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remmina: fix Python 3 not available on `PATH`
Date: Fri, 23 May 2025 03:24:56 +0000
Message-ID: <410017.patch.5d0d14796509@nixpkgs.nixlore.dev>
In-Reply-To: <410017@nixpkgs.nixlore.dev>
References: <410017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410017/commits/5d0d14796509873b9e5df9e96c43d1f2d0dea640
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remmina/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index 14faf6c54cf9..64fc46629ded 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -135,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
       ${lib.optionalString stdenv.hostPlatform.isDarwin ''
         --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
       ''}
+      --prefix PATH : "${lib.makeBinPath [ python3 ]}"
     )
   '';
 

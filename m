From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] gnome-control-center: remove absolute path in desktop entry
Date: Sun, 15 Dec 2024 13:51:53 +0000
Message-ID: <365374.patch.40df1589ca22@nixpkgs.nixlore.dev>
In-Reply-To: <365374@nixpkgs.nixlore.dev>
References: <365374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365374/commits/40df1589ca224ad7354d711057321d790f2111ff
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit ac1e883587fbeca09619b15217ed9fcbb1da345c)
---
 pkgs/by-name/gn/gnome-control-center/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-control-center/package.nix b/pkgs/by-name/gn/gnome-control-center/package.nix
index 6d10ce16a8db..9600b529c888 100644
--- a/pkgs/by-name/gn/gnome-control-center/package.nix
+++ b/pkgs/by-name/gn/gnome-control-center/package.nix
@@ -200,9 +200,6 @@ stdenv.mkDerivation (finalAttrs: {
       # WM keyboard shortcuts
       --prefix XDG_DATA_DIRS : "${mutter}/share"
     )
-    for i in $out/share/applications/*; do
-      substituteInPlace $i --replace "Exec=gnome-control-center" "Exec=$out/bin/gnome-control-center"
-    done
   '';
 
   separateDebugInfo = true;

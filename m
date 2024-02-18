From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] gitbutler: Use wrapGAppsHook
Date: Sun, 18 Feb 2024 05:35:17 +0000
Message-ID: <289664.patch.bb8955f68926@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/bb8955f689264e02041656cfa9abc81cc70b706d
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 3b115e2b2ad6..a21d11e33065 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -4,6 +4,7 @@
 , makeDesktopItem
 , gitbutler-ui
 , copyDesktopItems
+, wrapGAppsHook
 , pkg-config
 , perl
 , jq
@@ -30,7 +31,7 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [ copyDesktopItems pkg-config perl jq moreutils ];
+  nativeBuildInputs = [ copyDesktopItems wrapGAppsHook pkg-config perl jq moreutils ];
 
   buildInputs = [ libsoup webkitgtk ];
 

From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] gitbutler: Use glib-networking
Date: Sun, 18 Feb 2024 05:35:21 +0000
Message-ID: <289664.patch.54c0efbdb9c6@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/54c0efbdb9c65989a21b5d4bac8ae40ac172f4e2
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows backend API requests, such as those needed for logging in, to work.
---
 pkgs/by-name/gi/gitbutler/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 49af0aa40347..61d6ab8ce09c 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -11,6 +11,7 @@
 , moreutils
 , libsoup
 , webkitgtk
+, glib-networking
 , libayatana-appindicator
 , git
 }:
@@ -33,7 +34,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ copyDesktopItems wrapGAppsHook pkg-config perl jq moreutils ];
 
-  buildInputs = [ libsoup webkitgtk ];
+  buildInputs = [ libsoup webkitgtk glib-networking ];
 
   nativeCheckInputs = [ git ];
 

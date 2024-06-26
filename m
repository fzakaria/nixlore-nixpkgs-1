From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] contrast: restrict platforms to linux
Date: Wed, 26 Jun 2024 00:36:13 +0000
Message-ID: <322526.patch.6942f9d107af@nixpkgs.nixlore.dev>
In-Reply-To: <322526@nixpkgs.nixlore.dev>
References: <322526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322526/commits/6942f9d107afd9b18b2ba9a7c283acc75958cd72
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream meson project installing files and running checks specific
to linux without accounting for other platforms, so it seems to be the
only supported platform
---
 pkgs/by-name/co/contrast/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/contrast/package.nix b/pkgs/by-name/co/contrast/package.nix
index 3817f130996b..17b9abadbf2b 100644
--- a/pkgs/by-name/co/contrast/package.nix
+++ b/pkgs/by-name/co/contrast/package.nix
@@ -62,9 +62,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.gnome.org/World/design/contrast";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ getchoo ];
-    platforms = lib.platforms.unix;
-    # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
-    broken = stdenv.isDarwin;
     mainProgram = "contrast";
+    platforms = lib.platforms.linux;
   };
 }

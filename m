From: "harry-xm" <47099356+harry-xm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] numbat: unbreak on darwin
Date: Sun, 08 Dec 2024 17:47:38 +0000
Message-ID: <363303.patch.c3a2bcbdc866@nixpkgs.nixlore.dev>
In-Reply-To: <363303@nixpkgs.nixlore.dev>
References: <363303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363303/commits/c3a2bcbdc866113228687c175ea99c6be2779c6e
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass on macOS (arm64).
---
 pkgs/by-name/nu/numbat/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
index 778f478c62de..bb0424d357e3 100644
--- a/pkgs/by-name/nu/numbat/package.nix
+++ b/pkgs/by-name/nu/numbat/package.nix
@@ -61,7 +61,5 @@ rustPlatform.buildRustPackage rec {
       giomf
       atemu
     ];
-    # Failing tests on Darwin.
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }

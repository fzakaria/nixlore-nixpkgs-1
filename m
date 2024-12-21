From: "harry-xm" <47099356+harry-xm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numbat: unbreak on darwin
Date: Sat, 21 Dec 2024 04:29:54 +0000
Message-ID: <366999.patch.c3a2bcbdc866@nixpkgs.nixlore.dev>
In-Reply-To: <366999@nixpkgs.nixlore.dev>
References: <366999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366999/commits/c3a2bcbdc866113228687c175ea99c6be2779c6e
X-GitHub-Login: harry-xm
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

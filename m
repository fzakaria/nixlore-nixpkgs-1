From: "Vri" <vrifox@vrifox.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo: remove no longer required patch
Date: Thu, 04 Jul 2024 06:40:22 +0000
Message-ID: <324497.patch.7d38c0c69725@nixpkgs.nixlore.dev>
In-Reply-To: <324497@nixpkgs.nixlore.dev>
References: <324497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324497/commits/7d38c0c6972518f0b74a66ac8097d6c56ab6b3e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Credits to @emilylange :)
---
 pkgs/by-name/fo/forgejo/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index d084deca1f44..c12e105c1cb3 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -65,12 +65,6 @@ buildGoModule rec {
 
   patches = [
     ./static-root-path.patch
-    # Fix TestAddRecursiveExclude go test.
-    # This will be part of the upcoming v7.0.5 release at which point this needs to be removed again.
-    (fetchpatch {
-      url = "https://codeberg.org/forgejo/forgejo/commit/f01dc4b271f54201e60a7c795d784813eac3f7ce.patch";
-      sha256  = "sha256-1lPLVHBad+Fmk+6EFXKuMnmDUl5BkEYJuMkTPfdrCgU=";
-    })
   ];
 
   postPatch = ''

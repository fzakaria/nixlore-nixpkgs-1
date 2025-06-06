From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimix-cursors: fix build
Date: Fri, 06 Jun 2025 04:47:08 +0000
Message-ID: <414424.patch.80f686a32b35@nixpkgs.nixlore.dev>
In-Reply-To: <414424@nixpkgs.nixlore.dev>
References: <414424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414424/commits/80f686a32b35c68bc1d2e264ab64a377a5f70b01
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cairosvg` executable is no longer supplied by
`python3Packages.cairosvg`, use the top-level package instead.

(cherry picked from commit ab77870a4b3fd15031f7c66428fdc06aabf5800c)
---
 pkgs/by-name/vi/vimix-cursors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vimix-cursors/package.nix b/pkgs/by-name/vi/vimix-cursors/package.nix
index 665938ae02e4..b55a999ec03e 100644
--- a/pkgs/by-name/vi/vimix-cursors/package.nix
+++ b/pkgs/by-name/vi/vimix-cursors/package.nix
@@ -2,8 +2,8 @@
   lib,
   fetchFromGitHub,
   stdenvNoCC,
+  cairosvg,
   inkscape,
-  python3Packages,
   xcursorgen,
 }:
 stdenvNoCC.mkDerivation {
@@ -18,8 +18,8 @@ stdenvNoCC.mkDerivation {
   };
 
   nativeBuildInputs = [
+    cairosvg
     inkscape
-    python3Packages.cairosvg
     xcursorgen
   ];
 

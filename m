From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] graphicsmagick: remove tests.issue-157920
Date: Wed, 27 Mar 2024 03:07:43 +0000
Message-ID: <299388.patch.bbe887d37732@nixpkgs.nixlore.dev>
In-Reply-To: <299388@nixpkgs.nixlore.dev>
References: <299388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299388/commits/bbe887d37732ad8187b24f03447c9a89f607b6a1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires a file that does not exist yet.
---
 pkgs/by-name/gr/graphicsmagick/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
index 316139e45c57..2ac09ac6205d 100644
--- a/pkgs/by-name/gr/graphicsmagick/package.nix
+++ b/pkgs/by-name/gr/graphicsmagick/package.nix
@@ -78,13 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     imagemagick-compat = callPackage ./imagemagick-compat.nix {
       graphicsmagick = finalAttrs.finalPackage;
     };
-    tests = {
-      issue-157920 = runCommand "issue-157920-regression-test" {
-        buildInputs = [ finalAttrs.finalPackage ];
-      } ''
-        gm convert ${graphviz}/share/graphviz/doc/pdf/neatoguide.pdf jpg:$out
-      '';
-    };
   };
 
   meta = {

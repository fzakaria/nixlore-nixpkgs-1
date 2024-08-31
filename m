From: "Mica" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/by-name/co/color-transformation-language/package.nix
Date: Sat, 31 Aug 2024 23:46:13 +0000
Message-ID: <338697.patch.338c0472b7a7@nixpkgs.nixlore.dev>
In-Reply-To: <338697@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697/commits/338c0472b7a7ef14ba917227327b5cf7979471c0
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Baker <ConnorBaker01@Gmail.com>
---
 pkgs/by-name/co/color-transformation-language/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/color-transformation-language/package.nix b/pkgs/by-name/co/color-transformation-language/package.nix
index 0568552dc30b..cccc877c10dc 100644
--- a/pkgs/by-name/co/color-transformation-language/package.nix
+++ b/pkgs/by-name/co/color-transformation-language/package.nix
@@ -9,14 +9,14 @@
   aces-container,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ctl";
   version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "ampas";
     repo = "CTL";
-    rev = "ctl-${version}";
+    rev = "ctl-${finalAttrs.version}";
     hash = "sha256-jG+38jsPw+4CEAbOG+hudfPBPbZLG+Om7PszkFa6DuI=";
   };
 
@@ -37,4 +37,4 @@ stdenv.mkDerivation rec {
     mainProgram = "ctl";
     platforms = lib.platforms.all;
   };
-}
+})

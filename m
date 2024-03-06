From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.asciicast: Use xz.dev, not lzma.dev
Date: Wed, 06 Mar 2024 01:58:04 +0000
Message-ID: <293625.patch.be2aa8babf33@nixpkgs.nixlore.dev>
In-Reply-To: <293625@nixpkgs.nixlore.dev>
References: <293625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293625/commits/be2aa8babf336fe283d32a22fc0cb64dd82f1e8f
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lzma` is an alias which isn't allowed to be used inside nixpkgs.
See https://github.com/NixOS/nixpkgs/pull/291604#issuecomment-1979935173.
---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2259fb5b9b71..02ff603f0d25 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -517,7 +517,7 @@ let
 
   packagesWithBuildInputs = {
     # sort -t '=' -k 2
-    asciicast = with pkgs; [ lzma.dev bzip2.dev zlib.dev icu.dev ];
+    asciicast = with pkgs; [ xz.dev bzip2.dev zlib.dev icu.dev ];
     svKomodo = [ pkgs.which ];
     nat = [ pkgs.which ];
     nat_templatebrains = [ pkgs.which ];

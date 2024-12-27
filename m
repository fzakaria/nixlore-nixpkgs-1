From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcms2: Stop propagating dependencies
Date: Fri, 27 Dec 2024 18:00:33 +0000
Message-ID: <368600.patch.c150b4c3b4c4@nixpkgs.nixlore.dev>
In-Reply-To: <368600@nixpkgs.nixlore.dev>
References: <368600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368600/commits/c150b4c3b4c478059fac27f591b2ccdf28bbc613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were propagated from the beginning (2d9d69cb63afe9c68b2871a97397ad9a0d399445)
but I cannot see any reason for that. They are not mentioned in the pkg-config file.
And the three libraries only appear to be used by jpgicc/tificc programs.
---
 pkgs/by-name/lc/lcms2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lc/lcms2/package.nix b/pkgs/by-name/lc/lcms2/package.nix
index d78841ef5c85..17af27ccd36b 100644
--- a/pkgs/by-name/lc/lcms2/package.nix
+++ b/pkgs/by-name/lc/lcms2/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     "out"
   ];
 
-  propagatedBuildInputs = [
+  buildInputs = [
     libtiff
     libjpeg
     zlib

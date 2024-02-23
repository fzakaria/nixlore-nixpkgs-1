From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] rPackages.hdf5r: with more recent hdf5 lib
Date: Fri, 23 Feb 2024 22:31:29 +0000
Message-ID: <291004.patch.288297b656bf@nixpkgs.nixlore.dev>
In-Reply-To: <291004@nixpkgs.nixlore.dev>
References: <291004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291004/commits/288297b656bf93d1816b54c3069949f0348c4f2b
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e321292df17d..2a91af80ee77 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -483,7 +483,10 @@ let
     affyio = [ pkgs.zlib.dev ];
     snpStats = [ pkgs.zlib.dev ];
     vcfppR = [ pkgs.curl.dev pkgs.bzip2 pkgs.zlib.dev pkgs.xz];
-    hdf5r = [ pkgs.hdf5_1_10.dev ];
+    hdf5r = [ (pkgs.hdf5_1_10.dev.overrideAttrs (prev: new: {
+      version = pkgs.hdf5.dev.version;
+      src = pkgs.hdf5.dev.src;
+    }))]; # latest hdf5.dev compiled without cmake - required
     httpgd = with pkgs; [ cairo.dev ];
     SymTS = [ pkgs.gsl ];
     VBLPCM = [ pkgs.gsl ];

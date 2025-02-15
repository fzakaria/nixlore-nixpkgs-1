From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] man-pages: use finalAttrs pattern
Date: Sat, 15 Feb 2025 18:47:20 +0000
Message-ID: <382390.patch.efffe2ad3172@nixpkgs.nixlore.dev>
In-Reply-To: <382390@nixpkgs.nixlore.dev>
References: <382390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382390/commits/efffe2ad3172a1336c5a629b9e83dbbf1d7f14b7
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-pages/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index 9154a4759420..66634bbc9f31 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -4,12 +4,12 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "man-pages";
   version = "6.9.1";
 
   src = fetchurl {
-    url = "mirror://kernel/linux/docs/man-pages/${pname}-${version}.tar.xz";
+    url = "mirror://kernel/linux/docs/man-pages/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
     hash = "sha256-4jy6wp8RC6Vx8NqFI+edNzaRRm7X8qMTAXIYF9NFML0=";
   };
 
@@ -38,4 +38,4 @@ stdenv.mkDerivation rec {
     platforms = with platforms; unix;
     priority = 30; # if a package comes with its own man page, prefer it
   };
-}
+})

From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] fontforge: remove unused uthash dependency
Date: Tue, 15 Jul 2025 10:58:41 +0000
Message-ID: <425387.patch.afade4de8697@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/afade4de86973440393b7f605e0b9fd47ac6e47c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed the uthash dependency in 2019 [1].
It us unnecessary to add this dependency in nixpkgs,
and just unnecessarily bloats closure size.

[1] https://github.com/fontforge/fontforge/commit/1ec62319a976ad7e09d26a4b63ef37daf90f853d
---
 pkgs/by-name/fo/fontforge/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 86d50584db48..fbeb886f257f 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -5,7 +5,6 @@
   fetchpatch,
   replaceVars,
   cmake,
-  uthash,
   pkg-config,
   python3,
   freetype,
@@ -99,7 +98,6 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       readline
-      uthash
       woff2
       zeromq
       py

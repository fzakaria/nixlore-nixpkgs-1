From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ttf2pt1: modernize
Date: Sun, 30 Mar 2025 01:07:49 +0000
Message-ID: <394493.patch.9a9d6d44fe4b@nixpkgs.nixlore.dev>
In-Reply-To: <394493@nixpkgs.nixlore.dev>
References: <394493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394493/commits/9a9d6d44fe4b5c02aa17bce255d16d2e25d3b324
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace `rec` with `finalAttrs`
---
 pkgs/by-name/tt/ttf2pt1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttf2pt1/package.nix b/pkgs/by-name/tt/ttf2pt1/package.nix
index 116692bc667f..67f27ccb9bd3 100644
--- a/pkgs/by-name/tt/ttf2pt1/package.nix
+++ b/pkgs/by-name/tt/ttf2pt1/package.nix
@@ -7,12 +7,12 @@
   fetchpatch,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ttf2pt1";
   version = "3.4.4";
 
   src = fetchurl {
-    url = "mirror://sourceforge/ttf2pt1/ttf2pt1-${version}.tgz";
+    url = "mirror://sourceforge/ttf2pt1/ttf2pt1-${finalAttrs.version}.tgz";
     sha256 = "1l718n4k4widx49xz7qrj4mybzb8q67kp2jw7f47604ips4654mf";
   };
 
@@ -50,4 +50,4 @@ stdenv.mkDerivation rec {
     license = "ttf2pt1";
     platforms = lib.platforms.linux;
   };
-}
+})

From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rxp: modernize
Date: Sun, 30 Mar 2025 16:12:29 +0000
Message-ID: <394654.patch.4e80ecff96b4@nixpkgs.nixlore.dev>
In-Reply-To: <394654@nixpkgs.nixlore.dev>
References: <394654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394654/commits/4e80ecff96b4853138c702cbb3b8db6db9e21267
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace `rec` with `finalAttrs`
---
 pkgs/by-name/rx/rxp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rx/rxp/package.nix b/pkgs/by-name/rx/rxp/package.nix
index 41c036089c24..98c94cd7b672 100644
--- a/pkgs/by-name/rx/rxp/package.nix
+++ b/pkgs/by-name/rx/rxp/package.nix
@@ -4,12 +4,12 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rxp";
   version = "1.5.2";
 
   src = fetchurl {
-    url = "https://www.inf.ed.ac.uk/research/isddarch/admin/rxp-${version}.tar.gz";
+    url = "https://www.inf.ed.ac.uk/research/isddarch/admin/rxp-${finalAttrs.version}.tar.gz";
     hash = "sha256-+mQbSlGF0KHZYQyCRbnVr/WXLBoooNqU8+ONafbBRRM=";
   };
 
@@ -20,4 +20,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     mainProgram = "rxp";
   };
-}
+})

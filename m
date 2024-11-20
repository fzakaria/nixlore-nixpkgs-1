From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lnav: enable debug symbols
Date: Wed, 20 Nov 2024 21:38:34 +0000
Message-ID: <357675.patch.439337b9e694@nixpkgs.nixlore.dev>
In-Reply-To: <357675@nixpkgs.nixlore.dev>
References: <357675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357675/commits/439337b9e6941fa07799402e537b29aa41881158
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lnav crashes more than the average program, let's say
---
 pkgs/by-name/ln/lnav/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index 29b3c3bc530f..bb01473eac89 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
   };
 
   enableParallelBuilding = true;
+  separateDebugInfo = true;
 
   strictDeps = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];

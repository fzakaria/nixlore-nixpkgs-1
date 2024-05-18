From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netcdffortran: refactor to use env.XXX
Date: Sat, 18 May 2024 14:43:30 +0000
Message-ID: <312683.patch.d3e038ca912b@nixpkgs.nixlore.dev>
In-Reply-To: <312683@nixpkgs.nixlore.dev>
References: <312683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312683/commits/d3e038ca912b7c57b8e361ce42b8d3c34f2b8186
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/development/libraries/netcdf-fortran/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/netcdf-fortran/default.nix b/pkgs/development/libraries/netcdf-fortran/default.nix
index 1b9c8835df92..0edc956eee60 100644
--- a/pkgs/development/libraries/netcdf-fortran/default.nix
+++ b/pkgs/development/libraries/netcdf-fortran/default.nix
@@ -17,7 +17,10 @@ stdenv.mkDerivation rec {
       CoreServices
       SystemConfiguration
     ];
-  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin ("-F${CoreServices}/Library/Frameworks -F${SystemConfiguration}/Library/Frameworks");
+  env.NIX_LDFLAGS = toString (lib.optionals stdenv.isDarwin [
+    "-F${CoreServices}/Library/Frameworks"
+    "-F${SystemConfiguration}/Library/Frameworks"
+  ]);
   doCheck = true;
 
   FFLAGS = [ "-std=legacy" ];

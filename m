From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gmt: let it find libraries automatically
Date: Mon, 09 Sep 2024 07:46:52 +0000
Message-ID: <340707.patch.eccfe1c0ad40@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707/commits/eccfe1c0ad400df7a7eb50aae7b7d8953900a050
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/gmt/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/gis/gmt/default.nix b/pkgs/applications/gis/gmt/default.nix
index 2aff73095635..9eb1bde4266d 100644
--- a/pkgs/applications/gis/gmt/default.nix
+++ b/pkgs/applications/gis/gmt/default.nix
@@ -86,18 +86,10 @@ in stdenv.mkDerivation (finalAttrs: {
       "-DGSHHG_ROOT=${gshhg-gmt.out}/share/gshhg-gmt"
       "-DCOPY_DCW:BOOL=FALSE"
       "-DDCW_ROOT=${dcw-gmt.out}/share/dcw-gmt"
-      "-DGDAL_ROOT=${gdal.out}"
-      "-DNETCDF_ROOT=${netcdf'.out}"
-      "-DPCRE_ROOT=${pcre.out}"
       "-DGMT_INSTALL_TRADITIONAL_FOLDERNAMES:BOOL=FALSE"
       "-DGMT_ENABLE_OPENMP:BOOL=TRUE"
       "-DGMT_INSTALL_MODULE_LINKS:BOOL=FALSE"
       "-DLICENSE_RESTRICTED=LGPL" # "GPL" and "no" also valid
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      "-DFFTW3_ROOT=${fftwSinglePrec.dev}"
-      "-DLAPACK_LIBRARY=${lapack}/lib/liblapack.so"
-      "-DBLAS_LIBRARY=${blas}/lib/libblas.so"
     ];
 
   meta = {

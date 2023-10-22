From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flint: 2.9.0 -> 3.1.2
Date: Sun, 22 Oct 2023 09:36:18 +0000
Message-ID: <262701.patch.891d19312467@nixpkgs.nixlore.dev>
In-Reply-To: <262701@nixpkgs.nixlore.dev>
References: <262701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262701/commits/891d193124678ccd5c4701fe20a991dc5ede69cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/flint/default.nix | 63 --------------------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 pkgs/development/libraries/flint/default.nix

diff --git a/pkgs/development/libraries/flint/default.nix b/pkgs/development/libraries/flint/default.nix
deleted file mode 100644
index daeba1616798..000000000000
--- a/pkgs/development/libraries/flint/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gmp,
-  mpfr,
-  ntl,
-  openblas ? null,
-  blas,
-  lapack,
-  withBlas ? true,
-}:
-
-assert
-  withBlas
-  -> openblas != null && blas.implementation == "openblas" && lapack.implementation == "openblas";
-
-stdenv.mkDerivation rec {
-  pname = "flint";
-  version = "2.9.0";
-
-  src = fetchurl {
-    url = "https://www.flintlib.org/flint-${version}.tar.gz";
-    sha256 = "sha256-L8CQ1RAzyTII5sENQGOXpTyYOuU0O5WOsl9ypXpM52o=";
-  };
-
-  buildInputs =
-    [
-      gmp
-      mpfr
-      ntl
-    ]
-    ++ lib.optionals withBlas [
-      openblas
-    ];
-
-  propagatedBuildInputs = [
-    mpfr # flint.h includes mpfr.h
-  ];
-
-  configureFlags =
-    [
-      "--with-gmp=${gmp}"
-      "--with-mpfr=${mpfr}"
-      "--with-ntl=${ntl}"
-    ]
-    ++ lib.optionals withBlas [
-      "--with-blas=${openblas}"
-    ];
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Fast Library for Number Theory";
-    license = licenses.gpl2Plus;
-    maintainers = teams.sage.members;
-    platforms = platforms.unix;
-    homepage = "https://www.flintlib.org/";
-    downloadPage = "https://www.flintlib.org/downloads.html";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22d0b9ba20f3..7552aa5de6aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8496,7 +8496,7 @@ with pkgs;
   };
   fftwMpi = fftw.override { enableMpi = true; };
 
-  flint = callPackage ../development/libraries/flint { };
+  flint = flint3;
 
   flint3 = callPackage ../development/libraries/flint/3.nix { };
 

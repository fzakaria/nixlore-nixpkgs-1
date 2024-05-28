From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.spMC: fixed build
Date: Tue, 28 May 2024 15:07:56 +0000
Message-ID: <315381.patch.b841a48d3a20@nixpkgs.nixlore.dev>
In-Reply-To: <315381@nixpkgs.nixlore.dev>
References: <315381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315381/commits/b841a48d3a20d0d6b8457e7892b84350d5c2c993
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix        | 4 ----
 pkgs/development/r-modules/patches/spMC.patch | 8 --------
 2 files changed, 12 deletions(-)
 delete mode 100644 pkgs/development/r-modules/patches/spMC.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 80df4bbe8dd4..a02764d6b6d3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1372,10 +1372,6 @@ let
       PKG_LIBS = "-L${pkgs.blas}/lib -lblas -L${pkgs.lapack}/lib -llapack";
     });
 
-    spMC = old.spMC.overrideAttrs (attrs: {
-      patches = [ ./patches/spMC.patch ];
-    });
-
     FLAMES = old.FLAMES.overrideAttrs (attrs: {
       patches = [ ./patches/FLAMES.patch ];
     });
diff --git a/pkgs/development/r-modules/patches/spMC.patch b/pkgs/development/r-modules/patches/spMC.patch
deleted file mode 100644
index 04239d721c07..000000000000
--- a/pkgs/development/r-modules/patches/spMC.patch
+++ /dev/null
@@ -1,8 +0,0 @@
-Only in spMC_orig: spMC
-diff -ru -x '*~' spMC_orig/src/Makevars spMC/src/Makevars
---- spMC_orig/src/Makevars	2014-09-19 21:23:30.000000000 +0900
-+++ spMC/src/Makevars	2014-10-25 18:14:48.366954769 +0900
-@@ -1,2 +1,2 @@
- PKG_CFLAGS=$(SHLIB_OPENMP_CFLAGS)
--PKG_LIBS=$(SHLIB_OPENMP_CFLAGS) $(BLAS_LIBS) $(LAPACK_LIBS) $(FLIBS)
-+PKG_LIBS=$(SHLIB_OPENMP_CFLAGS) $(LAPACK_LIBS) $(BLAS_LIBS) $(FLIBS)

From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] scipopt-scip: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:08:25 +0000
Message-ID: <601206.patch.e31ebeed20c7@nixpkgs.nixlore.dev>
In-Reply-To: <601206@nixpkgs.nixlore.dev>
References: <601206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601206/commits/e31ebeed20c7daa578f77c3da5d4fd51c1581c8d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-scip/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
index 01c7858ffa87..eb4df2774f08 100644
--- a/pkgs/by-name/sc/scipopt-scip/package.nix
+++ b/pkgs/by-name/sc/scipopt-scip/package.nix
@@ -29,7 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dR2H18xLbLko3AQMiEwAL5mzLYcUD9U9g3AjWDT5Kz8=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ];
 
   buildInputs = [
     scipopt-soplex
@@ -40,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     onetbb
     boost
-    gfortran
     criterion
   ]
   ++ lib.optional enableZimpl scipopt-zimpl;

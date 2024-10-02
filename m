From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] xrootd: modernize cmakeFlags
Date: Wed, 02 Oct 2024 15:24:36 +0000
Message-ID: <345954.patch.4a13a18e28f2@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954/commits/4a13a18e28f2decbe96cf10f6f9222e5a13a8977
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use lib.cmakeBool and lib.cmakeFeatures instead of if TRUE else FALSE.
---
 pkgs/by-name/xr/xrootd/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
index 4487db9b5697..308a389eae47 100644
--- a/pkgs/by-name/xr/xrootd/package.nix
+++ b/pkgs/by-name/xr/xrootd/package.nix
@@ -120,17 +120,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags =
     [
-      "-DXRootD_VERSION_STRING=${finalAttrs.version}"
-      "-DFORCE_ENABLED=TRUE"
-      "-DENABLE_DAVIX=TRUE"
-      "-DENABLE_FUSE=${if (!stdenv.hostPlatform.isDarwin) then "TRUE" else "FALSE"}" # not supported
-      "-DENABLE_MACAROONS=OFF"
-      "-DENABLE_PYTHON=FALSE" # built separately
-      "-DENABLE_SCITOKENS=TRUE"
-      "-DENABLE_VOMS=${if stdenv.hostPlatform.isLinux then "TRUE" else "FALSE"}"
+      (lib.cmakeFeature "XRootD_VERSION_STRING" finalAttrs.version)
+      (lib.cmakeBool "FORCE_ENABLED" true)
+      (lib.cmakeBool "ENABLE_DAVIX" true)
+      (lib.cmakeBool "ENABLE_FUSE" (!stdenv.hostPlatform.isDarwin)) # XRootD doesn't support MacFUSE
+      (lib.cmakeBool "ENABLE_MACAROONS" false)
+      (lib.cmakeBool "ENABLE_PYTHON" false) # built separately
+      (lib.cmakeBool "ENABLE_SCITOKENS" true)
+      (lib.cmakeBool "ENABLE_VOMS" stdenv.hostPlatform.isLinux)
     ]
     ++ lib.optionals enableTestRunner [
-      "-DENABLE_TESTS=TRUE"
+      (lib.cmakeBool "ENABLE_TESTS" true)
     ];
 
   postFixup = lib.optionalString (externalEtc != null) ''

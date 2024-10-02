From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] xrootd: fix the cmake flags influenced by enableTestRunner
Date: Wed, 02 Oct 2024 15:24:35 +0000
Message-ID: <345954.patch.3f9372d31b8e@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954/commits/3f9372d31b8eee1aa470c1085dac6ad2f67e0dfc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrootd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
index d59dd6f6b32d..4487db9b5697 100644
--- a/pkgs/by-name/xr/xrootd/package.nix
+++ b/pkgs/by-name/xr/xrootd/package.nix
@@ -121,16 +121,16 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags =
     [
       "-DXRootD_VERSION_STRING=${finalAttrs.version}"
-    ]
-    ++ lib.optionals enableTestRunner [
       "-DFORCE_ENABLED=TRUE"
       "-DENABLE_DAVIX=TRUE"
       "-DENABLE_FUSE=${if (!stdenv.hostPlatform.isDarwin) then "TRUE" else "FALSE"}" # not supported
       "-DENABLE_MACAROONS=OFF"
       "-DENABLE_PYTHON=FALSE" # built separately
       "-DENABLE_SCITOKENS=TRUE"
-      "-DENABLE_TESTS=TRUE"
       "-DENABLE_VOMS=${if stdenv.hostPlatform.isLinux then "TRUE" else "FALSE"}"
+    ]
+    ++ lib.optionals enableTestRunner [
+      "-DENABLE_TESTS=TRUE"
     ];
 
   postFixup = lib.optionalString (externalEtc != null) ''

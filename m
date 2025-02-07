From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openusd: fix build
Date: Fri, 07 Feb 2025 05:59:33 +0000
Message-ID: <380003.patch.fb5865b24f35@nixpkgs.nixlore.dev>
In-Reply-To: <380003@nixpkgs.nixlore.dev>
References: <380003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380003/commits/fb5865b24f35011a4571e4ecd1fda753b72ef105
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openusd/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 0d1c36df8028..c8b6395444da 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -105,7 +105,9 @@ buildPythonPackage rec {
     (lib.cmakeBool "PXR_BUILD_PYTHON_DOCUMENTATION" withDocs)
     (lib.cmakeBool "PXR_BUILD_USDVIEW" withUsdView)
     (lib.cmakeBool "PXR_BUILD_USD_TOOLS" withTools)
-    (lib.cmakeBool "PXR_ENABLE_MATERIALX_SUPPORT" true)
+    (lib.cmakeBool "PXR_BUILD_IMAGING" true)
+    (lib.cmakeBool "PXR_BUILD_OPENIMAGEIO_PLUGIN" true)
+    (lib.cmakeBool "PXR_ENABLE_MATERIALX_SUPPORT" (!stdenv.hostPlatform.isDarwin))
     (lib.cmakeBool "PXR_ENABLE_OSL_SUPPORT" (!stdenv.hostPlatform.isDarwin && withOsl))
   ];
 
@@ -169,6 +171,10 @@ buildPythonPackage rec {
     "pxr.Usd"
   ];
 
+  postPatch = ''
+    rm cmake/modules/FindOpenImageIO.cmake
+  '';
+
   postInstall =
     ''
       # Make python lib properly accessible

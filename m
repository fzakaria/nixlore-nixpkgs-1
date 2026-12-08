From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taglib: enable structuredAttrs, modernize
Date: Tue, 08 Dec 2026 11:40:43 +0000
Message-ID: <599204.patch.a4dc4637edc9@nixpkgs.nixlore.dev>
In-Reply-To: <599204@nixpkgs.nixlore.dev>
References: <599204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599204/commits/a4dc4637edc9457467850346d31599f4925442f6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208114043.ZLQZQb7Gf5xxX1msBPAL_4zVH-NgaQ3AUzhapTUIjgs@z>

---
 pkgs/by-name/ta/taglib/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taglib/package.nix b/pkgs/by-name/ta/taglib/package.nix
index 5ffaa2c167b8..16906b19e996 100644
--- a/pkgs/by-name/ta/taglib/package.nix
+++ b/pkgs/by-name/ta/taglib/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "taglib";
     repo = "taglib";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8q7goHzzAfiqjy+l1gtSVhiLIuwzbcKa3qywtnj1f9s=";
   };
 
@@ -32,7 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  __structuredAttrs = true;
 
   meta = {
     homepage = "https://taglib.org/";
@@ -53,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
       "taglib"
       "taglib_c"
     ];
+    cmakeConfigModules = [
+      "taglib"
+    ];
     platforms = lib.platforms.all;
   };
 })

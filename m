From: "Joshua Leivenzon" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mimalloc: Fixes and portability improvements
Date: Sat, 08 Feb 2025 07:51:45 +0000
Message-ID: <380289.patch.a3b71a1ff39a@nixpkgs.nixlore.dev>
In-Reply-To: <380289@nixpkgs.nixlore.dev>
References: <380289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380289/commits/a3b71a1ff39ad611839d92138d4f03453f1af561
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimalloc/package.nix | 38 ++++++++++++++++++++--------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
index 7a92d86dca13..ca1d67929bff 100644
--- a/pkgs/by-name/mi/mimalloc/package.nix
+++ b/pkgs/by-name/mi/mimalloc/package.nix
@@ -5,19 +5,20 @@
   cmake,
   ninja,
   secureBuild ? false,
+  localDynamicTLS ? false,
 }:
 
 let
   soext = stdenv.hostPlatform.extensions.sharedLibrary;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mimalloc";
   version = "2.1.8";
 
   src = fetchFromGitHub {
     owner = "microsoft";
-    repo = pname;
-    rev = "v${version}";
+    repo = "mimalloc";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-C0cqYiXxx8tW3plUZrfAJYKeY36opGKymkZ/CWrVuEI=";
   };
 
@@ -34,15 +35,32 @@ stdenv.mkDerivation rec {
     cmake
     ninja
   ];
-  cmakeFlags =
-    [ "-DMI_INSTALL_TOPLEVEL=ON" ]
-    ++ lib.optionals secureBuild [ "-DMI_SECURE=ON" ]
-    ++ lib.optionals stdenv.hostPlatform.isStatic [ "-DMI_BUILD_SHARED=OFF" ]
-    ++ lib.optionals (!doCheck) [ "-DMI_BUILD_TESTS=OFF" ];
+  cmakeFlags = [
+    (lib.cmakeBool "MI_INSTALL_TOPLEVEL" true)
+    (lib.cmakeBool "DMI_SECURE" secureBuild)
+    (lib.cmakeBool "MI_BUILD_SHARED" (
+      !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries
+    ))
+    (lib.cmakeBool "MI_LIBC_MUSL" (stdenv.hostPlatform.libc == "musl"))
+    (lib.cmakeBool "MI_LOCAL_DYNAMIC_TLS" localDynamicTLS)
+    (lib.cmakeBool "MI_BUILD_TESTS" finalAttrs.doCheck)
+
+    # MI_OPT_ARCH is inaccurate (e.g. it assumes aarch64 == armv8.1-a).
+    # Nixpkgs's native platform configuration does a better job.
+    (lib.cmakeBool "MI_OPT_ARCH" false)
+  ];
+
+  postPatch = ''
+    substituteInPlace cmake/mimalloc-config.cmake \
+      --replace-fail 'string(REPLACE "/lib/cmake" "/lib" MIMALLOC_LIBRARY_DIR "''${MIMALLOC_CMAKE_DIR}")' \
+                     "set(MIMALLOC_LIBRARY_DIR \"$out/lib\")" \
+      --replace-fail 'string(REPLACE "/lib/cmake/" "/lib/" MIMALLOC_OBJECT_DIR "''${CMAKE_CURRENT_LIST_DIR}")' \
+                     "set(MIMALLOC_OBJECT_DIR \"$out/lib\")"
+  '';
 
   postInstall =
     let
-      rel = lib.versions.majorMinor version;
+      rel = lib.versions.majorMinor finalAttrs.version;
       suffix = if stdenv.hostPlatform.isLinux then "${soext}.${rel}" else ".${rel}${soext}";
     in
     ''
@@ -75,4 +93,4 @@ stdenv.mkDerivation rec {
       thoughtpolice
     ];
   };
-}
+})

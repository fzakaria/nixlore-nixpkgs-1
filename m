From: "Joshua Leivenzon" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mimalloc: Fixes and portability improvements
Date: Tue, 10 Jun 2025 16:51:38 +0000
Message-ID: <415633.patch.9b986c917b21@nixpkgs.nixlore.dev>
In-Reply-To: <415633@nixpkgs.nixlore.dev>
References: <415633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415633/commits/9b986c917b2188cc434a5b7d9b71b4142daebb2c
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
Co-authored-by: SandaruKasa <sandarukasa@ya.ru>
---
 pkgs/by-name/mi/mimalloc/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
index 6fd605e64521..faccc49d6699 100644
--- a/pkgs/by-name/mi/mimalloc/package.nix
+++ b/pkgs/by-name/mi/mimalloc/package.nix
@@ -37,10 +37,19 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = lib.mapAttrsToList lib.cmakeBool {
     MI_INSTALL_TOPLEVEL = true;
     MI_SECURE = secureBuild;
-    MI_BUILD_SHARED = !stdenv.hostPlatform.isStatic;
+    MI_BUILD_SHARED = stdenv.hostPlatform.hasSharedLibraries;
+    MI_LIBC_MUSL = stdenv.hostPlatform.libc == "musl";
     MI_BUILD_TESTS = finalAttrs.doCheck;
   };
 
+  postPatch = ''
+    substituteInPlace cmake/mimalloc-config.cmake \
+      --replace-fail 'string(REPLACE "/lib/cmake" "/lib" MIMALLOC_LIBRARY_DIR "''${MIMALLOC_CMAKE_DIR}")' \
+                     "set(MIMALLOC_LIBRARY_DIR \"$out/lib\")" \
+      --replace-fail 'string(REPLACE "/lib/cmake/" "/lib/" MIMALLOC_OBJECT_DIR "''${CMAKE_CURRENT_LIST_DIR}")' \
+                     "set(MIMALLOC_OBJECT_DIR \"$out/lib\")"
+  '';
+
   postInstall =
     let
       rel = lib.versions.majorMinor finalAttrs.version;

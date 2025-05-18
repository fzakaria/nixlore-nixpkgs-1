From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu: set correct git revision
Date: Sun, 18 May 2025 21:14:28 +0000
Message-ID: <408501.patch.9a444fd46a6a@nixpkgs.nixlore.dev>
In-Reply-To: <408501@nixpkgs.nixlore.dev>
References: <408501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408501/commits/9a444fd46a6a33584bfd46484f6bfbc09cc7fa65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b335f1d5dd73dd858ba216b049ce77ef055e9acb)
---
 pkgs/by-name/do/dolphin-emu/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 3b945d1a564d..79e343544514 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -59,8 +59,15 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dolphin-emu";
     repo = "dolphin";
     tag = finalAttrs.version;
+    hash = "sha256-1IqrQi2aBUFpa3n/WI7nF1wqBPyyfpv02YIFfX/911w=";
     fetchSubmodules = true;
-    hash = "sha256-vhXiEgJO8sEv937Ed87LaS7289PLZlxQGFTZGFjs1So=";
+    leaveDotGit = true;
+    postFetch = ''
+      pushd $out
+      git rev-parse HEAD 2>/dev/null >$out/COMMIT
+      find $out -name .git -print0 | xargs -0 rm -rf
+      popd
+    '';
   };
 
   strictDeps = true;
@@ -124,7 +131,6 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags =
     [
       (lib.cmakeFeature "DISTRIBUTOR" "NixOS")
-      (lib.cmakeFeature "DOLPHIN_WC_REVISION" finalAttrs.src.rev)
       (lib.cmakeFeature "DOLPHIN_WC_DESCRIBE" finalAttrs.version)
       (lib.cmakeFeature "DOLPHIN_WC_BRANCH" "master")
     ]
@@ -138,6 +144,10 @@ stdenv.mkDerivation (finalAttrs: {
       # Note: The updater isn't available on linux, so we don't need to disable it there.
       (lib.cmakeBool "ENABLE_AUTOUPDATE" false)
     ];
+  preConfigure = ''
+    appendToVar cmakeFlags "-DDOLPHIN_WC_REVISION=$(cat COMMIT)"
+    rm COMMIT
+  '';
 
   qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"

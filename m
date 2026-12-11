From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] cegui: fix build on darwin
Date: Fri, 11 Dec 2026 15:51:54 +0000
Message-ID: <600860.patch.9f0ecbed6316@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/9f0ecbed631670bfe1ace16c95d72b189d838a86
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ce/cegui/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/cegui/package.nix b/pkgs/by-name/ce/cegui/package.nix
index d6e02caff28e..ad3617700dc3 100644
--- a/pkgs/by-name/ce/cegui/package.nix
+++ b/pkgs/by-name/ce/cegui/package.nix
@@ -48,6 +48,9 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
+    (lib.cmakeFeature "CEGUI_APPLE_DYLIB_INSTALL_PATH" "${placeholder "out"}/lib")
+    # the sample app bundle has symlinks to the build directory
+    (lib.cmakeBool "CEGUI_SAMPLES_ENABLED" false)
   ];
 
   passthru.updateScript = unstableGitUpdater {
@@ -59,8 +62,6 @@ stdenv.mkDerivation {
   };
 
   meta = {
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/paroj/cegui";
     description = "C++ Library for creating GUIs";
     mainProgram = "CEGUISampleFramework-0.9999";

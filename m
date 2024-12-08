From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ztags: unstable-2023-09-07 -> 1.0.1
Date: Sun, 08 Dec 2024 04:42:28 +0000
Message-ID: <363058.patch.694d00837401@nixpkgs.nixlore.dev>
In-Reply-To: <363058@nixpkgs.nixlore.dev>
References: <363058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363058/commits/694d008374017ed3daede51c2b001a81f7434eeb
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zt/ztags/package.nix | 37 ++++++++++++++++++-------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/zt/ztags/package.nix b/pkgs/by-name/zt/ztags/package.nix
index 25010cc0cc67..c2529025ff8d 100644
--- a/pkgs/by-name/zt/ztags/package.nix
+++ b/pkgs/by-name/zt/ztags/package.nix
@@ -1,36 +1,43 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, scdoc
-, zig_0_11
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  scdoc,
+  zig_0_13,
+  apple-sdk_11,
 }:
 
-stdenv.mkDerivation {
+let
+  zig = zig_0_13;
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "ztags";
-  version = "unstable-2023-09-07";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "gpanders";
     repo = "ztags";
-    rev = "6cdbd6dcdeda0d1ab9ad30261000e3d21b2407e6";
-    hash = "sha256-lff5L7MG8RJdJM/YebJKDkKfkG4oumC0HytiCUOUG5Q=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XDwHuQ+UwScolxyxCHJUmxxG+OgKvZmNGQEZlfywV2s=";
   };
 
   nativeBuildInputs = [
     scdoc
-    zig_0_11.hook
+    zig.hook
   ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
+
   postInstall = ''
     zig build docs --prefix $out
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Generate tags files for Zig projects";
     homepage = "https://github.com/gpanders/ztags";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ figsoda ];
     mainProgram = "ztags";
-    inherit (zig_0_11.meta) platforms;
+    inherit (zig.meta) platforms;
   };
-}
+})

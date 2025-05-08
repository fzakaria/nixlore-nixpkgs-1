From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: remove double patching
Date: Thu, 08 May 2025 10:57:38 +0000
Message-ID: <405201.patch.dc866d9b4272@nixpkgs.nixlore.dev>
In-Reply-To: <405201@nixpkgs.nixlore.dev>
References: <405201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405201/commits/dc866d9b427294e79aad698ce2cfb8e8a1231fda
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 7cbc307604f0..6fea6313b0f2 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -28,10 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs --build build_odin.sh
   '';
 
-  postPatch = ''
-    patchShebangs ./build_odin.sh
-  '';
-
   LLVM_CONFIG = lib.getExe' llvmPackages.llvm.dev "llvm-config";
 
   dontConfigure = true;

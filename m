From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: patch shebang in build script
Date: Wed, 07 May 2025 17:32:37 +0000
Message-ID: <404992.patch.408ec71c038b@nixpkgs.nixlore.dev>
In-Reply-To: <404992@nixpkgs.nixlore.dev>
References: <404992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404992/commits/408ec71c038b35f989e507d0989a86421b5e62b8
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index c30f50c52bda..6cb955599112 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation {
   patches = [
     ./darwin-remove-impure-links.patch
   ];
+  postPatch = ''
+    patchShebangs --build build_odin.sh
+  '';
 
   LLVM_CONFIG = "${llvmPackages.llvm.dev}/bin/llvm-config";
 

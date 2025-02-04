From: "Ricardo Valero de la Rosa" <55701657+ricardo-valero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hotfix for darwin build
Date: Tue, 04 Feb 2025 06:05:49 +0000
Message-ID: <379272.patch.20a3dbb7a2c9@nixpkgs.nixlore.dev>
In-Reply-To: <379272@nixpkgs.nixlore.dev>
References: <379272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379272/commits/20a3dbb7a2c95278ac98a5cd4c1d202d6401c125
X-GitHub-Login: ricardo-valero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
index 5cae5d2671c4..79a43f70ad67 100644
--- a/pkgs/by-name/c3/c3c/package.nix
+++ b/pkgs/by-name/c3/c3c/package.nix
@@ -23,8 +23,8 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "\''${LLVM_LIBRARY_DIRS}" "${llvmPackages.lld.lib}/lib ${llvmPackages.llvm.lib}/lib"
+    substituteInPlace CMakeLists.txt --replace-fail "\''${LLVM_LIBRARY_DIR}/clang/\''${LLVM_MAJOR_VERSION}" "${llvmPackages.compiler-rt}"
+    substituteInPlace CMakeLists.txt --replace-fail "\''${LLVM_LIBRARY_DIRS}" "${llvmPackages.lld.lib}/lib ${llvmPackages.llvm.lib}/lib"
   '';
 
   nativeBuildInputs = [ cmake ];
@@ -35,7 +35,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     curl
     libxml2
     libffi
-  ] ++ lib.optionals llvmPackages.stdenv.hostPlatform.isDarwin [ xar ];
+  ] ++ lib.optionals llvmPackages.stdenv.hostPlatform.isDarwin [ xar llvmPackages.compiler-rt ];
 
   nativeCheckInputs = [ python3 ];
 

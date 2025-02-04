From: "Ricardo Valero de la Rosa" <55701657+ricardo-valero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-fmt :P
Date: Tue, 04 Feb 2025 06:05:50 +0000
Message-ID: <379272.patch.d6443b9c3351@nixpkgs.nixlore.dev>
In-Reply-To: <379272@nixpkgs.nixlore.dev>
References: <379272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379272/commits/d6443b9c33514af7c1d43f1e8b3b482eb8f3d541
X-GitHub-Login: ricardo-valero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3c/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
index 79a43f70ad67..fb978f77e43d 100644
--- a/pkgs/by-name/c3/c3c/package.nix
+++ b/pkgs/by-name/c3/c3c/package.nix
@@ -29,13 +29,18 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [
-    llvmPackages.llvm
-    llvmPackages.lld
-    curl
-    libxml2
-    libffi
-  ] ++ lib.optionals llvmPackages.stdenv.hostPlatform.isDarwin [ xar llvmPackages.compiler-rt ];
+  buildInputs =
+    [
+      llvmPackages.llvm
+      llvmPackages.lld
+      curl
+      libxml2
+      libffi
+    ]
+    ++ lib.optionals llvmPackages.stdenv.hostPlatform.isDarwin [
+      xar
+      llvmPackages.compiler-rt
+    ];
 
   nativeCheckInputs = [ python3 ];
 

From: "yanglsh" <yanglsh@shanghaitech.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tomlplusplus: add header-only option
Date: Mon, 07 Apr 2025 15:30:39 +0000
Message-ID: <396842.patch.d99c1f30a89a@nixpkgs.nixlore.dev>
In-Reply-To: <396842@nixpkgs.nixlore.dev>
References: <396842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396842/commits/d99c1f30a89ac850a2bd81c093d6ecf0dd43c093
X-GitHub-Login: profetia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomlplusplus/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index 1dbdf62c90c6..fe5069ccff6b 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -10,6 +10,9 @@
   pkg-config,
   stdenv,
   testers,
+
+  # whether to build the package as a header-only library
+  enableHeaderOnly ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,10 +47,16 @@ stdenv.mkDerivation (finalAttrs: {
     glibcLocales
   ];
 
-  mesonFlags = [
-    "-Dbuild_tests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
-    "-Dbuild_examples=true"
-  ];
+  mesonFlags =
+    if enableHeaderOnly then
+      [        
+        "-Dcompile_library=false"
+      ]
+    else
+      [
+        "-Dbuild_tests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
+        "-Dbuild_examples=true"
+      ];
 
   # almost all tests fail on Darwin with the following exception:
   # libc++abi: terminating due to uncaught exception of type std::runtime_error: collate_byname<char>::collate_byname failed to construct for

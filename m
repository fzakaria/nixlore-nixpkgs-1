From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] z3-cmake: init
Date: Sun, 16 Mar 2025 20:09:44 +0000
Message-ID: <390476.patch.672437c261c9@nixpkgs.nixlore.dev>
In-Reply-To: <390476@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476/commits/672437c261c9fffba31b8069a09021a4d3768bde
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lach <iam@lach.pw>
---
 .../0001-fix-pkgconfig-prefixes.patch         | 29 +++++++++++++++++++
 pkgs/by-name/z3/z3-cmake/package.nix          | 23 +++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/z3/z3-cmake/0001-fix-pkgconfig-prefixes.patch
 create mode 100644 pkgs/by-name/z3/z3-cmake/package.nix

diff --git a/pkgs/by-name/z3/z3-cmake/0001-fix-pkgconfig-prefixes.patch b/pkgs/by-name/z3/z3-cmake/0001-fix-pkgconfig-prefixes.patch
new file mode 100644
index 000000000000..2d8843f8c48f
--- /dev/null
+++ b/pkgs/by-name/z3/z3-cmake/0001-fix-pkgconfig-prefixes.patch
@@ -0,0 +1,29 @@
+From b978d9f7573c6e3ea7ab8bd5d73846eba159fbc5 Mon Sep 17 00:00:00 2001
+From: Lach <iam@lach.pw>
+Date: Sat, 15 Mar 2025 19:38:44 +0100
+Subject: [PATCH] fix: pkgconfig prefixes
+
+Signed-off-by: Lach <iam@lach.pw>
+---
+ z3.pc.cmake.in | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/z3.pc.cmake.in b/z3.pc.cmake.in
+index 436dd62..78fb937 100644
+--- a/z3.pc.cmake.in
++++ b/z3.pc.cmake.in
+@@ -1,8 +1,8 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=@CMAKE_INSTALL_PREFIX@
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-sharedlibdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_LIBDIR@
++sharedlibdir=@CMAKE_INSTALL_LIBDIR@
++includedir=@CMAKE_INSTALL_INCLUDEDIR@
+ 
+ Name: z3
+ Description: The Z3 Theorem Prover
+-- 
+2.48.1
+
diff --git a/pkgs/by-name/z3/z3-cmake/package.nix b/pkgs/by-name/z3/z3-cmake/package.nix
new file mode 100644
index 000000000000..b34100c97c44
--- /dev/null
+++ b/pkgs/by-name/z3/z3-cmake/package.nix
@@ -0,0 +1,23 @@
+{
+  stdenv,
+  z3,
+  cmake,
+  python3,
+}:
+
+stdenv.mkDerivation {
+  inherit (z3) pname version src;
+
+  patches = [
+    ./0001-fix-pkgconfig-prefixes.patch
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+}

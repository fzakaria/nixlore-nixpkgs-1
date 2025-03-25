From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nettee: move to by-name/
Date: Tue, 25 Mar 2025 22:17:01 +0000
Message-ID: <393218.patch.5a441fd2f27d@nixpkgs.nixlore.dev>
In-Reply-To: <393218@nixpkgs.nixlore.dev>
References: <393218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393218/commits/5a441fd2f27de02894449fbdb7aba487042772b0
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nettee/fix-cmake-output.patch | 25 +++++++++++++
 pkgs/by-name/ne/nettee/package.nix            | 36 +++++++++++++++++++
 pkgs/tools/networking/nettee/default.nix      | 36 -------------------
 .../networking/nettee/fix-cmake-output.patch  | 25 -------------
 pkgs/top-level/all-packages.nix               |  4 ---
 5 files changed, 61 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/ne/nettee/fix-cmake-output.patch
 create mode 100644 pkgs/by-name/ne/nettee/package.nix
 delete mode 100644 pkgs/tools/networking/nettee/default.nix
 delete mode 100644 pkgs/tools/networking/nettee/fix-cmake-output.patch

diff --git a/pkgs/by-name/ne/nettee/fix-cmake-output.patch b/pkgs/by-name/ne/nettee/fix-cmake-output.patch
new file mode 100644
index 000000000000..205cfa36bc62
--- /dev/null
+++ b/pkgs/by-name/ne/nettee/fix-cmake-output.patch
@@ -0,0 +1,25 @@
+Index: a/CMakeLists.txt
+===================================================================
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -6,17 +6,18 @@
+ SET(FS11 -D_POSIX_SOURCE)
+ endif (UNIX)
+ 
+ #modify next line if a different installation target is required
+-SET(CMAKE_INSTALL_PREFIX "/usr/local")
+-SET(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_INSTALL_PREFIX}/bin)
++#SET(CMAKE_INSTALL_PREFIX "/usr/local")
++#SET(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_INSTALL_PREFIX}/bin)
+ add_executable(nettee               nettee.c rb.c nio.c)
+ ###add_executable(stub_child_process   stub_child_process.c rb.c nio.c)
+ ###add_executable(stub_parent_process  stub_parent_process.c rb.c nio.c)
+ #
+ target_compile_options(nettee                PRIVATE ${FS9} ${FS10} ${FS11})
+ ###target_compile_options(stub_child_process    PRIVATE ${FS9}  ${FS11})
+ ###target_compile_options(stub_parent_process   PRIVATE ${FS9}  ${FS11})
++install(TARGETS nettee DESTINATION "${CMAKE_INSTALL_PREFIX}/bin")
+ #
+ #####################################################
+ #
+ #install man pages
diff --git a/pkgs/by-name/ne/nettee/package.nix b/pkgs/by-name/ne/nettee/package.nix
new file mode 100644
index 000000000000..949cf1bde017
--- /dev/null
+++ b/pkgs/by-name/ne/nettee/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nettee";
+  version = "0.3.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/nettee/nettee-${finalAttrs.version}.tar.gz";
+    hash = "sha256-WeZ18CLexdWy8RlHNh0Oo/6KXxzShZT8/xklAWyB8ss=";
+  };
+
+  patches = [ ./fix-cmake-output.patch ];
+
+  nativeBuildInputs = [ cmake ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://sourceforge.net/projects/nettee";
+    description = ''Network "tee" program'';
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Profpatsch ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nettee";
+  };
+})
diff --git a/pkgs/tools/networking/nettee/default.nix b/pkgs/tools/networking/nettee/default.nix
deleted file mode 100644
index 949cf1bde017..000000000000
--- a/pkgs/tools/networking/nettee/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cmake,
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nettee";
-  version = "0.3.5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/nettee/nettee-${finalAttrs.version}.tar.gz";
-    hash = "sha256-WeZ18CLexdWy8RlHNh0Oo/6KXxzShZT8/xklAWyB8ss=";
-  };
-
-  patches = [ ./fix-cmake-output.patch ];
-
-  nativeBuildInputs = [ cmake ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = "-version";
-  doInstallCheck = true;
-
-  meta = {
-    homepage = "https://sourceforge.net/projects/nettee";
-    description = ''Network "tee" program'';
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ Profpatsch ];
-    platforms = lib.platforms.linux;
-    mainProgram = "nettee";
-  };
-})
diff --git a/pkgs/tools/networking/nettee/fix-cmake-output.patch b/pkgs/tools/networking/nettee/fix-cmake-output.patch
deleted file mode 100644
index 205cfa36bc62..000000000000
--- a/pkgs/tools/networking/nettee/fix-cmake-output.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-Index: a/CMakeLists.txt
-===================================================================
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -6,17 +6,18 @@
- SET(FS11 -D_POSIX_SOURCE)
- endif (UNIX)
- 
- #modify next line if a different installation target is required
--SET(CMAKE_INSTALL_PREFIX "/usr/local")
--SET(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_INSTALL_PREFIX}/bin)
-+#SET(CMAKE_INSTALL_PREFIX "/usr/local")
-+#SET(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_INSTALL_PREFIX}/bin)
- add_executable(nettee               nettee.c rb.c nio.c)
- ###add_executable(stub_child_process   stub_child_process.c rb.c nio.c)
- ###add_executable(stub_parent_process  stub_parent_process.c rb.c nio.c)
- #
- target_compile_options(nettee                PRIVATE ${FS9} ${FS10} ${FS11})
- ###target_compile_options(stub_child_process    PRIVATE ${FS9}  ${FS11})
- ###target_compile_options(stub_parent_process   PRIVATE ${FS9}  ${FS11})
-+install(TARGETS nettee DESTINATION "${CMAKE_INSTALL_PREFIX}/bin")
- #
- #####################################################
- #
- #install man pages
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4402029d4d5..20670836c15f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10235,10 +10235,6 @@ with pkgs;
     inherit (skawarePackages) cleanPackaging;
   };
 
-  nettee = callPackage ../tools/networking/nettee {
-    inherit (skawarePackages) cleanPackaging;
-  };
-
   slibGuile = callPackage ../development/libraries/slib {
     scheme = guile;
   };

From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abpoa: 1.5.1 -> 1.5.2
Date: Sat, 27 Jul 2024 09:57:08 +0000
Message-ID: <330368.patch.a414c8b4ac37@nixpkgs.nixlore.dev>
In-Reply-To: <330368@nixpkgs.nixlore.dev>
References: <330368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330368/commits/a414c8b4ac37780260339086fd04dfb659377986
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yangao07/abPOA/compare/refs/tags/v1.5.1...v1.5.2

Changelog: https://github.com/yangao07/abPOA/releases/tag/refs/tags/v1.5.2
---
 pkgs/by-name/ab/abpoa/package.nix     |  6 +++---
 pkgs/by-name/ab/abpoa/simd-arch.patch | 16 ++++++++--------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ab/abpoa/package.nix b/pkgs/by-name/ab/abpoa/package.nix
index 361f80a3b5e5..7641674e61b1 100644
--- a/pkgs/by-name/ab/abpoa/package.nix
+++ b/pkgs/by-name/ab/abpoa/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "${lib.optionalString enablePython "py"}abpoa";
-  version = "1.5.1";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "yangao07";
     repo = "abPOA";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-nPMzkWkjUI+vZExNEvJa24KrR0pWGk89Mvp7TCyka/w=";
+    hash = "sha256-gS0PO7K4hN+3k2NF8enri1FzM80H2I+a3MNaKsm74xM=";
   };
 
   patches = [ ./simd-arch.patch ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = lib.optionals enablePython (
     with python3Packages;
     [
-      cython
+      cython_0
       pypaBuildHook
       pypaInstallHook
       pythonImportsCheckHook
diff --git a/pkgs/by-name/ab/abpoa/simd-arch.patch b/pkgs/by-name/ab/abpoa/simd-arch.patch
index 424a2a4711d5..eb30b5a5993f 100644
--- a/pkgs/by-name/ab/abpoa/simd-arch.patch
+++ b/pkgs/by-name/ab/abpoa/simd-arch.patch
@@ -1,25 +1,25 @@
 diff --git a/setup.py b/setup.py
-index 52c0e7e..f88ec08 100644
+index c6fc019..49fb3c8 100644
 --- a/setup.py
 +++ b/setup.py
-@@ -11,11 +11,12 @@ simde = ['-DUSE_SIMDE', '-DSIMDE_ENABLE_NATIVE_ALIASES']
+@@ -14,11 +14,12 @@ machine_arch = os.popen("uname -m").readlines()[0].rsplit()[0]
  
- if platform.system() == "Darwin":
+ if machine_system == "Darwin":
      # note: see https://github.com/pypa/wheel/issues/406
 -    simd_flag = ['-march=native', '-D__AVX2__', '-mmacosx-version-min=10.9']
-     if platform.machine() in ["aarch64", "arm64"]:
+     if machine_arch in ["aarch64", "arm64"]:
 +        simd_flag = ['-march=armv8-a+simd', '-D__AVX2__', '-mmacosx-version-min=10.9']
          os.environ['_PYTHON_HOST_PLATFORM'] = "macosx-10.9-arm64"
          os.environ['ARCHFLAGS'] = "-arch arm64"
-     else:
+     else: # x86_64
 +        simd_flag = ['-msse2', '-mmacosx-version-min=10.9']
          os.environ['_PYTHON_HOST_PLATFORM'] = "macosx-10.9-x86_64"
          os.environ['ARCHFLAGS'] = "-arch x86_64"
  else:
-@@ -24,7 +25,7 @@ else:
-     elif platform.machine() in ["aarch32"]:
+@@ -27,7 +28,7 @@ else:
+     elif machine_arch in ["aarch32"]:
          simd_flag = ['-march=armv8-a+simd', '-mfpu=auto -D__AVX2__']
-     else:
+     else: # x86_64
 -        simd_flag=['-march=native']
 +        simd_flag=[]
          if os.getenv('SSE4', False):

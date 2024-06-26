From: "Jon D." <1498920+dyercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponyc: 0.54.0 -> 0.58.5
Date: Wed, 26 Jun 2024 19:51:30 +0000
Message-ID: <322726.patch.ebaa500ffbd6@nixpkgs.nixlore.dev>
In-Reply-To: <322726@nixpkgs.nixlore.dev>
References: <322726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322726/commits/ebaa500ffbd60a7f97a95a7e9a87b0f49d558642
X-GitHub-Login: dyercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/ponylang/ponyc/releases/tag/0.58.5
---
 pkgs/development/compilers/ponyc/default.nix     |  4 ++--
 .../compilers/ponyc/disable-tests.patch          |  4 ++--
 .../compilers/ponyc/make-safe-for-sandbox.patch  | 16 ++--------------
 3 files changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index c7008ec22a8a..c8712ef53fcf 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (rec {
   pname = "ponyc";
-  version = "0.54.0";
+  version = "0.58.5";
 
   src = fetchFromGitHub {
     owner = "ponylang";
     repo = pname;
     rev = version;
-    hash = "sha256-qFPubqGfK0WCun6QA1OveyDJj7Wf6SQpky7pEb7qsf4=";
+    hash = "sha256-ZJ8iBZ8T9H/Ds7/uTqdAuXQhZRZl8o3T+NVpPu9OvSw=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/development/compilers/ponyc/disable-tests.patch b/pkgs/development/compilers/ponyc/disable-tests.patch
index b3d83483a5f8..9768f2472514 100644
--- a/pkgs/development/compilers/ponyc/disable-tests.patch
+++ b/pkgs/development/compilers/ponyc/disable-tests.patch
@@ -1,8 +1,8 @@
 diff --git a/packages/net/_test.pony b/packages/net/_test.pony
-index 9044dfb1..f0ea10f7 100644
+index ea24992d..7e54f4a3 100644
 --- a/packages/net/_test.pony
 +++ b/packages/net/_test.pony
-@@ -26,11 +26,6 @@ actor \nodoc\ Main is TestList
+@@ -21,11 +21,6 @@ actor \nodoc\ Main is TestList
        test(_TestTCPThrottle)
      end
  
diff --git a/pkgs/development/compilers/ponyc/make-safe-for-sandbox.patch b/pkgs/development/compilers/ponyc/make-safe-for-sandbox.patch
index 098b61c18867..ceba0d758c63 100644
--- a/pkgs/development/compilers/ponyc/make-safe-for-sandbox.patch
+++ b/pkgs/development/compilers/ponyc/make-safe-for-sandbox.patch
@@ -1,14 +1,5 @@
-From e26ae067644ea780f050fb900bd850027bb86456 Mon Sep 17 00:00:00 2001
-From: superherointj <5861043+superherointj@users.noreply.github.com>
-Date: Tue, 7 Mar 2023 14:59:31 -0300
-Subject: [PATCH] make-safe-for-sandbox.patch
-
----
- lib/CMakeLists.txt | 80 ++--------------------------------------------
- 1 file changed, 2 insertions(+), 78 deletions(-)
-
 diff --git a/lib/CMakeLists.txt b/lib/CMakeLists.txt
-index 129e26e6..d25bdf9d 100644
+index 8d853b4b..9a9f46bf 100644
 --- a/lib/CMakeLists.txt
 +++ b/lib/CMakeLists.txt
 @@ -32,14 +32,14 @@ endif()
@@ -34,7 +25,7 @@ index 129e26e6..d25bdf9d 100644
  
 -find_package(Git)
 -
--set(LLVM_DESIRED_HASH "1f9140064dfbfb0bbda8e51306ea51080b2f7aac")
+-set(LLVM_DESIRED_HASH "8dfdcc7b7bf66834a761bd8de445840ef68e4d1a")
 -set(PATCHES_DESIRED_HASH "3e16c097794cb669a8f6a0bd7600b440205ac5c29a6135750c2e83263eb16a95")
 -
 -if(GIT_FOUND)
@@ -111,6 +102,3 @@ index 129e26e6..d25bdf9d 100644
  message("Building targets: ${LLVM_TARGETS_TO_BUILD}")
  
  set(LLVM_ENABLE_BINDINGS OFF CACHE BOOL "ponyc specific override of LLVM cache entry")
--- 
-2.39.2
-

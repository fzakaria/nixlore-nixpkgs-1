From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp-jwt: 1.4 -> 1.5
Date: Wed, 02 Jul 2025 14:43:21 +0000
Message-ID: <421812.patch.0b53b294a93a@nixpkgs.nixlore.dev>
In-Reply-To: <421812@nixpkgs.nixlore.dev>
References: <421812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421812/commits/0b53b294a93a9b749b0f8a7cc23e586a33dc87ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 437f2274265d3e4d672ce01dab4b6c8a84a5cee1)
---
 pkgs/by-name/cp/cpp-jwt/fix-version.patch | 12 ------------
 pkgs/by-name/cp/cpp-jwt/package.nix       |  7 ++-----
 2 files changed, 2 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/cp/cpp-jwt/fix-version.patch

diff --git a/pkgs/by-name/cp/cpp-jwt/fix-version.patch b/pkgs/by-name/cp/cpp-jwt/fix-version.patch
deleted file mode 100644
index d04525e15464..000000000000
--- a/pkgs/by-name/cp/cpp-jwt/fix-version.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 2f35431..f08eb22 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,5 +1,5 @@
- cmake_minimum_required(VERSION 3.5.0)
--project(cpp-jwt VERSION 1.2.0)
-+project(cpp-jwt VERSION 1.4.0)
- 
- option(CPP_JWT_BUILD_EXAMPLES "build examples" ON)
- option(CPP_JWT_BUILD_TESTS "build tests" ON)
- 
\ No newline at end of file
diff --git a/pkgs/by-name/cp/cpp-jwt/package.nix b/pkgs/by-name/cp/cpp-jwt/package.nix
index 838916f65566..05dc6730104f 100644
--- a/pkgs/by-name/cp/cpp-jwt/package.nix
+++ b/pkgs/by-name/cp/cpp-jwt/package.nix
@@ -10,18 +10,15 @@
 
 stdenv.mkDerivation rec {
   pname = "cpp-jwt";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "arun11299";
     repo = "cpp-jwt";
     rev = "v${version}";
-    sha256 = "sha256-5hVsFanTCT/uLLXrnb2kMvmL6qs9RXVkvxdWaT6m4mk=";
+    sha256 = "sha256-l1FevNhGX7vouKmGh/ypCcmZQLMpHJ4JFUp5dnNMEwg=";
   };
 
-  # fix reported version
-  patches = [ ./fix-version.patch ];
-
   cmakeFlags = [
     "-DCPP_JWT_USE_VENDORED_NLOHMANN_JSON=OFF"
     "-DCPP_JWT_BUILD_EXAMPLES=OFF"

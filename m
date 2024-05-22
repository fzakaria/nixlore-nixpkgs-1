From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] process-cpp: Refactor
Date: Wed, 22 May 2024 18:47:29 +0000
Message-ID: <313759.patch.d853de5189d5@nixpkgs.nixlore.dev>
In-Reply-To: <313759@nixpkgs.nixlore.dev>
References: <313759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313759/commits/d853de5189d5b35e3ea01e35b21ee9f03a79be19
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to finalAttrs pattern
- Add pkgConfigModules & test
- Add updateScript
- Switch to src.hash
---
 pkgs/by-name/pr/process-cpp/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
index 96032483b4f7..068302370126 100644
--- a/pkgs/by-name/pr/process-cpp/package.nix
+++ b/pkgs/by-name/pr/process-cpp/package.nix
@@ -1,13 +1,15 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, testers
+, unstableGitUpdater
 , cmake
 , boost
 , properties-cpp
 , pkg-config
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "process-cpp";
   version = "unstable-2021-05-11";
 
@@ -16,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "ubports";
     repo = "development/core/lib-cpp/process-cpp";
     rev = "ee6d99a3278343f5fdcec7ed3dad38763e257310";
-    sha256 = "sha256-jDYXKCzrg/ZGFC2xpyfkn/f7J3t0cdOwHK2mLlYWNN0=";
+    hash = "sha256-jDYXKCzrg/ZGFC2xpyfkn/f7J3t0cdOwHK2mLlYWNN0=";
   };
 
   postPatch = ''
@@ -40,11 +42,17 @@ stdenv.mkDerivation rec {
     properties-cpp
   ];
 
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = unstableGitUpdater { };
+  };
+
   meta = with lib; {
     description = "A simple convenience library for handling processes in C++11";
     homepage = "https://gitlab.com/ubports/development/core/lib-cpp/process-cpp";
     license = with licenses; [ gpl3Only lgpl3Only ];
     maintainers = with maintainers; [ onny OPNA2608 ];
     platforms = platforms.linux;
+    pkgConfigModules = [ "process-cpp" ];
   };
-}
+})

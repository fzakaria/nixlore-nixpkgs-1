From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] process-cpp: Refactor
Date: Wed, 05 Jun 2024 11:08:41 +0000
Message-ID: <317419.patch.8f7bd00f25ce@nixpkgs.nixlore.dev>
In-Reply-To: <317419@nixpkgs.nixlore.dev>
References: <317419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317419/commits/8f7bd00f25ce2100fa8719b9501f961960107223
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to finalAttrs pattern
- Add pkgConfigModules & test
- Add updateScript
- Switch to src.hash

(cherry picked from commit d853de5189d5b35e3ea01e35b21ee9f03a79be19)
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

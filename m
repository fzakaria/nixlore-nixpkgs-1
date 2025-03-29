From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/54] xdg-utils-cxx: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:47 +0000
Message-ID: <394444.patch.9f77ea85a7d2@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/9f77ea85a7d20603f6cfae860184dd5ea81019a5
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/xd/xdg-utils-cxx/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-utils-cxx/package.nix b/pkgs/by-name/xd/xdg-utils-cxx/package.nix
index d5c9e7c9aff8..459ff18a9707 100644
--- a/pkgs/by-name/xd/xdg-utils-cxx/package.nix
+++ b/pkgs/by-name/xd/xdg-utils-cxx/package.nix
@@ -19,6 +19,14 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
+  # Fix the build with CMake 4.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 3.0)' \
+        'cmake_minimum_required(VERSION 3.10)'
+  '';
+
   meta = with lib; {
     description = "Implementation of the FreeDesktop specifications to be used in c++ projects";
     homepage = "https://github.com/azubieta/xdg-utils-cxx";

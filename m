From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/54] ldacbt: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:46 +0000
Message-ID: <394444.patch.b1a62f956da6@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/b1a62f956da6b55268866d415e65586bfbde904e
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/ld/ldacbt/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ld/ldacbt/package.nix b/pkgs/by-name/ld/ldacbt/package.nix
index f92c1f564af8..0de3e7468a4b 100644
--- a/pkgs/by-name/ld/ldacbt/package.nix
+++ b/pkgs/by-name/ld/ldacbt/package.nix
@@ -31,6 +31,16 @@ stdenv.mkDerivation rec {
     "-DINSTALL_INCLUDEDIR=${placeholder "dev"}/include"
   ];
 
+  # Fix the build with CMake 4.
+  #
+  # See: <https://github.com/EHfive/ldacBT/pull/1>
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 3.0)' \
+        'cmake_minimum_required(VERSION 3.0...3.10)'
+  '';
+
   meta = with lib; {
     description = "AOSP libldac dispatcher";
     homepage = "https://github.com/EHfive/ldacBT";

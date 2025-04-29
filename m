From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libblake3: Use tbb32 pkgconfig package on 32-bit builds
Date: Tue, 29 Apr 2025 17:26:23 +0000
Message-ID: <402866.patch.a0d91feda2ac@nixpkgs.nixlore.dev>
In-Reply-To: <402866@nixpkgs.nixlore.dev>
References: <402866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402866/commits/a0d91feda2ac62d8b54368a4e75cb126bb9d9144
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a43486fe99b4c9778be6cdc77d9cd4b5c1c19af)
---
 pkgs/by-name/li/libblake3/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
index 38b3f8c14738..8f94941bff70 100644
--- a/pkgs/by-name/li/libblake3/package.nix
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   tbb_2021_11,
   useTBB ? true,
   darwinMinVersionHook,
@@ -19,6 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-IABVErXWYQFXZcwsFKfQhm3ox7UZUcW5uzVrGwsSp94=";
   };
 
+  patches = [
+    # build(cmake): Use tbb32 pkgconfig package on 32-bit builds (BLAKE3-team/BLAKE3#482)
+    (fetchpatch {
+      url = "https://github.com/BLAKE3-team/BLAKE3/commit/dab799623310c8f4be6575002d5c681c09a0e209.patch";
+      hash = "sha256-npCtM8nOFU8Tcu//IykjMs8aLU12d93+mIfKuxHkuaQ=";
+      relative = "c";
+    })
+  ];
+
   sourceRoot = finalAttrs.src.name + "/c";
 
   nativeBuildInputs = [ cmake ];

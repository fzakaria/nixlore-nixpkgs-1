From: "Antoine 'toinux' Wam" <toinux@maison.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixel: 4.1.0 -> 5.1.1
Date: Sun, 29 Dec 2024 13:39:36 +0000
Message-ID: <369124.patch.bdd148d1207c@nixpkgs.nixlore.dev>
In-Reply-To: <369124@nixpkgs.nixlore.dev>
References: <369124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369124/commits/bdd148d1207c1641bd44e978d3d008a77616a447
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 + Fix rust crate::ffi bindgen error w/ clang 18&19  by downgrading to 16
---
 pkgs/by-name/ni/nixel/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixel/package.nix b/pkgs/by-name/ni/nixel/package.nix
index 7a99a8ec3ac1..311b7c5e770e 100644
--- a/pkgs/by-name/ni/nixel/package.nix
+++ b/pkgs/by-name/ni/nixel/package.nix
@@ -3,22 +3,33 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  clang_16,
   testers,
   nixel,
 }:
-
-rustPlatform.buildRustPackage rec {
+let
+  clang = clang_16; # Until bindgen is updated with clang19 support
+  rustPlatform' = rustPlatform // {
+    bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };
+  };
+in
+rustPlatform'.buildRustPackage rec {
   pname = "nixel";
-  version = "4.1.0";
+  version = "5.1.1";
 
   src = fetchFromGitHub {
     owner = "kamadorueda";
     repo = pname;
     rev = version;
-    sha256 = "sha256-dQ3wzBTjteqk9rju+FMAO+ydimnGu24Y2DEDLX/P+1A=";
+    sha256 = "sha256-wIXZd8iujLqbgbV+abWmIfjDgQ8i6nyE5jTAs3OczXM=";
   };
 
-  cargoHash = "sha256-1OsHs0W3ji9Kgpv7nGY9XyGxJ4c0faN2VuFLsdwkgKY=";
+  cargoHash = "sha256-GJ2UO8MvujRxFjzdt2Tfrlfzv1jot9XCrmfBqTFVngI=";
+
+  nativeBuildInputs = [
+    # Workaround borrowed here where the same error were observed: https://github.com/NixOS/nixpkgs/issues/331240#issuecomment-2260565324
+    rustPlatform'.bindgenHook # with override { clang = clang_16; }
+  ];
 
   # Package requires a non reproducible submodule
   # https://github.com/kamadorueda/nixel/blob/2873bd84bf4fc540d0ae8af062e109cc9ad40454/.gitmodules#L7

From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wipeout-rewrite: unstable-2023-08-13 -> 0-unstable-2024-07-07
Date: Sat, 09 Nov 2024 00:33:29 +0000
Message-ID: <354647.patch.58b8cb66b91d@nixpkgs.nixlore.dev>
In-Reply-To: <354647@nixpkgs.nixlore.dev>
References: <354647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354647/commits/58b8cb66b91d7bbd629832a65b5362c0857a620a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipeout-rewrite/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wipeout-rewrite/package.nix b/pkgs/by-name/wi/wipeout-rewrite/package.nix
index 3453e540305c..24d51774a7bf 100644
--- a/pkgs/by-name/wi/wipeout-rewrite/package.nix
+++ b/pkgs/by-name/wi/wipeout-rewrite/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wipeout-rewrite";
-  version = "unstable-2023-08-13";
+  version = "0-unstable-2024-07-07";
 
   src = fetchFromGitHub {
     owner = "phoboslab";
     repo = "wipeout-rewrite";
-    rev = "7a9f757a79d5c6806252cc1268bda5cdef463e23";
-    hash = "sha256-21IG9mZPGgRhVkT087G+Bz/zLkknkHKGmWjSpcLw8vE=";
+    rev = "a372b51f59217da4a5208352123a4acca800783c";
+    hash = "sha256-RJrWOTb5cZ2rSgO/J8qW5ifMJryBaK6MDtYwQZfghS0=";
   };
 
   enableParallelBuilding = true;
@@ -45,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
   ];
 
+  # Force this to empty, so assets are looked up in CWD instead of $out/bin
+  env.NIX_CFLAGS_COMPILE = "-DPATH_ASSETS=";
+
   installPhase = ''
     runHook preInstall
 

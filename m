From: "unlsycn" <unlsycn@unlsycn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-lang: 3.0 -> 7.0
Date: Tue, 12 Nov 2024 11:49:53 +0000
Message-ID: <355401.patch.3c71f72eed9b@nixpkgs.nixlore.dev>
In-Reply-To: <355401@nixpkgs.nixlore.dev>
References: <355401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355401/commits/3c71f72eed9b22e67e4aaf01355e02b8ed38b39a
X-GitHub-Login: unlsycn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: unlsycn <unlsycn@unlsycn.com>
---
 pkgs/by-name/sv/sv-lang/package.nix | 29 +++++++----------------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 2bc5059b8b80..20cd12dc2fd5 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -5,36 +5,20 @@
 , catch2_3
 , cmake
 , ninja
-, fmt_9
+, fmt_11
+, mimalloc
 , python3
 }:
 
-let
-  # dependency for this library has been removed in master (i.e. next release)
-  unordered_dense = stdenv.mkDerivation rec {
-    version = "2.0.1";
-    pname = "unordered_dense";
-    src = fetchFromGitHub {
-      owner = "martinus";
-      repo = pname;
-      rev = "v${version}";
-      sha256 = "sha256-9zlWYAY4lOQsL9+MYukqavBi5k96FvglRgznLIwwRyw=";
-    };
-    nativeBuildInputs = [
-      cmake
-    ];
-  };
-
-in
 stdenv.mkDerivation rec {
   pname = "sv-lang";
-  version = "3.0";
+  version = "7.0";
 
   src = fetchFromGitHub {
     owner = "MikePopoloski";
     repo = "slang";
     rev = "v${version}";
-    sha256 = "sha256-v2sStvukLFMRXGeATxvizmnwEPDE4kwnS06n+37OrJA=";
+    sha256 = "sha256-msSc6jw2xbEZfOwtqwFEDIKcwf5SDKp+j15lVbNO98g=";
   };
 
   cmakeFlags = [
@@ -52,9 +36,9 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    unordered_dense
     boost182
-    fmt_9
+    fmt_11
+    mimalloc
     # though only used in tests, cmake will complain its absence when configuring
     catch2_3
   ];
@@ -70,5 +54,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ sharzy ];
     mainProgram = "slang";
     platforms = platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }

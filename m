From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcevcdec: 3.2.1 -> 3.3.5
Date: Sat, 22 Mar 2025 14:52:20 +0000
Message-ID: <392115.patch.43fc86ffb7a2@nixpkgs.nixlore.dev>
In-Reply-To: <392115@nixpkgs.nixlore.dev>
References: <392115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392115/commits/43fc86ffb7a2476d98272ed55de5402aa7a68738
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcevcdec/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
index e27c62ca9358..174c2557a506 100644
--- a/pkgs/by-name/lc/lcevcdec/package.nix
+++ b/pkgs/by-name/lc/lcevcdec/package.nix
@@ -2,7 +2,6 @@
   cmake,
   copyPkgconfigItems,
   fetchFromGitHub,
-  fetchpatch,
   fmt,
   git,
   gitUpdater,
@@ -19,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lcevcdec";
-  version = "3.2.1";
+  version = "3.3.5";
 
   outputs = [
     "out"
@@ -31,17 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "v-novaltd";
     repo = "LCEVCdec";
     tag = finalAttrs.version;
-    hash = "sha256-Nf0YntB1A3AH0MTXlfUHhxYbzZqeB0EH9Fe9Xrqdsts=";
+    hash = "sha256-PcV31lLABv7SGzrD/+rR9j1Z9/uZrp1hFPdW0EZwOqc=";
   };
 
-  patches = [
-    # fix for build with GCC 14
-    (fetchpatch {
-      url = "https://github.com/v-novaltd/LCEVCdec/commit/43ef5a17ec1ced77f834136945b3cbfe2e46b9b4.patch";
-      hash = "sha256-8OgPh6v+nmRIUB6flR93qOjvaL8fUJdqIe48ZA+8Pr0=";
-    })
-  ];
-
   postPatch =
     ''
       substituteInPlace cmake/tools/version_files.py \

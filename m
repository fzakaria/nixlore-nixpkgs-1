From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] pdftoipe: 7.2.24.1 -> 7.2.29.1
Date: Fri, 09 May 2025 16:40:55 +0000
Message-ID: <405646.patch.59c5d6afbd03@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646/commits/59c5d6afbd038f697ae593f51675994ab0d50755
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with latest Poppler.
---
 pkgs/by-name/pd/pdftoipe/package.nix | 22 ++--------------------
 1 file changed, 2 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/pd/pdftoipe/package.nix b/pkgs/by-name/pd/pdftoipe/package.nix
index 70e3fc58f3d9..3f4219e83d20 100644
--- a/pkgs/by-name/pd/pdftoipe/package.nix
+++ b/pkgs/by-name/pd/pdftoipe/package.nix
@@ -9,33 +9,15 @@
 
 stdenv.mkDerivation rec {
   pname = "pdftoipe";
-  version = "7.2.24.1";
+  version = "7.2.29.1";
 
   src = fetchFromGitHub {
     owner = "otfried";
     repo = "ipe-tools";
     rev = "v${version}";
-    hash = "sha256-jlrjrjzZQo79CKMySayhCm1dqLh89wOQuXrXa2aqc0k=";
+    hash = "sha256-6FI0ZLRrDmNFAKyht7hB94MsCy+TasD6Mb/rx6sdCdg=";
   };
 
-  patches = [
-    # Fix build with poppler > 22.03.0
-    # https://github.com/otfried/ipe-tools/pull/48
-    (fetchpatch {
-      url = "https://github.com/otfried/ipe-tools/commit/14335180432152ad094300d0afd00d8e390469b2.patch";
-      hash = "sha256-V3FmwG3bR6io/smxjasFJ5K0/u8RSFfdUX41ClGXhFc=";
-      stripLen = 1;
-      name = "poppler_fix_build_48.patch";
-    })
-    # https://github.com/otfried/ipe-tools/pull/55
-    (fetchpatch {
-      url = "https://github.com/otfried/ipe-tools/commit/65586fcd9cc39e482ae5a9abdb6f4932d9bb88c4.patch";
-      hash = "sha256-qr1AQyWHz1e2a65m05xSHFnP6oSP6qSmMVekNk2flRc=";
-      stripLen = 1;
-      name = "poppler_fix_build_55.patch";
-    })
-  ];
-
   sourceRoot = "${src.name}/pdftoipe";
 
   nativeBuildInputs = [ pkg-config ];

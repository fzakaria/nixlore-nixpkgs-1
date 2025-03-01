From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spades: 4.0.0 -> 4.1.0
Date: Sat, 01 Mar 2025 11:12:51 +0000
Message-ID: <386062.patch.bb9abd73464c@nixpkgs.nixlore.dev>
In-Reply-To: <386062@nixpkgs.nixlore.dev>
References: <386062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386062/commits/bb9abd73464c9ec1bc79673e78a1b7e01b72f243
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spades/package.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
index f17d0f6d0ebd..01f8063cbb3d 100644
--- a/pkgs/by-name/sp/spades/package.nix
+++ b/pkgs/by-name/sp/spades/package.nix
@@ -4,7 +4,6 @@
   bzip2,
   cmake,
   fetchFromGitHub,
-  fetchpatch,
   ncurses,
   python3,
   readline,
@@ -12,28 +11,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spades";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "ablab";
     repo = "spades";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-k2+ddJIgGE41KGZODovU9VdurbWerEtdqNrFDwyuFjo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JKtWlVf0nXXLgb6BxMgVVtEdjUOOYc0bPaFMDm5O6vg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
-  patches = [
-    # https://github.com/ablab/spades/pull/1314
-    (fetchpatch {
-      name = "copytree.patch";
-      url = "https://github.com/ablab/spades/commit/af1f756a46c5da669897b841d4f753af1eaa9588.patch";
-      hash = "sha256-tkT7hb0TqsbLkcTs9u43nzvV8bVdh3G9VKYqFFLrQv8=";
-      stripLen = 3;
-      extraPrefix = "projects/";
-    })
-  ];
-
   cmakeFlags = [
     "-DZLIB_ENABLE_TESTS=OFF"
     "-DSPADES_BUILD_INTERNAL=OFF"

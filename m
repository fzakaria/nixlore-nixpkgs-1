From: "Keto" <therealketo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ldid-procursus: Fix (possible) memory issues
Date: Mon, 02 Sep 2024 02:09:31 +0000
Message-ID: <338919.patch.97ceb876f088@nixpkgs.nixlore.dev>
In-Reply-To: <338919@nixpkgs.nixlore.dev>
References: <338919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338919/commits/97ceb876f0889e543129f9f6ccde03c20916063e
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some entitlements can lead to unexepected behavior, causing
the entire program to hang until all memory is leaked
---
 pkgs/by-name/ld/ldid-procursus/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ld/ldid-procursus/package.nix b/pkgs/by-name/ld/ldid-procursus/package.nix
index 5f84a975dc21..1b964935fb24 100644
--- a/pkgs/by-name/ld/ldid-procursus/package.nix
+++ b/pkgs/by-name/ld/ldid-procursus/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   installShellFiles,
+  fetchpatch,
   pkg-config,
   libplist,
   openssl,
@@ -32,9 +33,19 @@ stdenv.mkDerivation (finalAttrs: {
   stripDebugFlags = [ "--strip-unneeded" ];
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  dontConfigure = true;
+
+  patches = [
+    (fetchpatch {
+      name = "fix-memory-issues-with-various-entitlements.patch";
+      url = "https://github.com/ProcursusTeam/ldid/commit/f38a095aa0cc721c40050cb074116c153608a11b.patch";
+      hash = "sha256-D5o/E2tCbuNOv2D9UVaLEx8ZiwSB/wT0hf7XaTGzxE0=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "pkg-config" "$PKG_CONFIG"
+      --replace-fail "pkg-config" "$PKG_CONFIG"
   '';
 
   postInstall = ''

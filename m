From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: import scipy 1.15 update patch
Date: Sun, 09 Feb 2025 12:04:19 +0000
Message-ID: <380612.patch.c6fe1cdbaeea@nixpkgs.nixlore.dev>
In-Reply-To: <380612@nixpkgs.nixlore.dev>
References: <380612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380612/commits/c6fe1cdbaeeabc2c960ce8207f22254bcefe0044
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-src.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 749999e2ce2a..94bbf2c4deb0 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -83,6 +83,13 @@ stdenv.mkDerivation rec {
       hash = "sha256-xB0xg8dGLnSMdFK3/B5hkI9yzI5N3lUMhPZ89lDsp3s=";
     })
 
+    # https://github.com/sagemath/sage/pull/39261, landed in 10.6.beta4
+    (fetchpatch {
+      name = "scipy-1.15-update.patch";
+      url = "https://github.com/sagemath/sage/commit/545f5bf75084a7467aae0c0b34bc000ca996df78.diff";
+      hash = "sha256-CMwwZLPalU4jWyRf4jnYncEQbw980gt+7xtAtqypDG4=";
+    })
+
     # https://github.com/sagemath/sage/pull/38749, to land in 10.6.beta6
     (fetchpatch {
       name = "pari-2.17.1-update.patch";

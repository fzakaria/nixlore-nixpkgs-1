From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sage: adapt to scipy 1.16 update
Date: Wed, 09 Jul 2025 16:36:51 +0000
Message-ID: <423832.patch.739a7b4848c8@nixpkgs.nixlore.dev>
In-Reply-To: <423832@nixpkgs.nixlore.dev>
References: <423832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423832/commits/739a7b4848c875e333d47ab55b48ca30657baa7b
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-src.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 5cab886dbc58..26979068fc3a 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   fetchpatch,
+  fetchpatch2,
   fetchurl,
 }:
 
@@ -75,6 +76,13 @@ stdenv.mkDerivation rec {
       url = "https://github.com/sagemath/sage/pull/39737/commits/4e485497fb5e20a056ffd2178360b88f482447d8.patch";
       hash = "sha256-oIcFeol0SW5dE/iE6mbYyas3kXIjOwsG1k+h99R94x8=";
     })
+
+    # https://github.com/sagemath/sage/pull/40285, landed in 10.7.beta7
+    (fetchpatch2 {
+      name = "scipy-1.16-update.patch";
+      url = "https://github.com/sagemath/sage/commit/d0cbe9d353722580f98a327694f1a361c9b83ccd.patch?full_index=1";
+      hash = "sha256-uV2nttxCKDsNqMf1O+lUmuoiDrx7/CfiS00JBb9kiM8=";
+    })
   ];
 
   patches = nixPatches ++ bugfixPatches ++ packageUpgradePatches;

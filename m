From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: fix relevant broken symlinks, ignore others
Date: Sat, 08 Feb 2025 20:11:51 +0000
Message-ID: <380444.patch.b003be32a43c@nixpkgs.nixlore.dev>
In-Reply-To: <380444@nixpkgs.nixlore.dev>
References: <380444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380444/commits/b003be32a43c2b08f4858d612b7ea874765f9cd4
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/package.nix  | 4 ++--
 pkgs/by-name/sa/sage/sage-src.nix | 3 +++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
index a3f06f4a9e45..b8888c50e8af 100644
--- a/pkgs/by-name/sa/sage/package.nix
+++ b/pkgs/by-name/sa/sage/package.nix
@@ -48,8 +48,8 @@ let
     ];
     language = "sage";
     # just one 16x16 logo is available
-    logo32 = "${sage-src}/src/doc/common/themes/sage/static/sageicon.png";
-    logo64 = "${sage-src}/src/doc/common/themes/sage/static/sageicon.png";
+    logo32 = "${sage-src}/src/doc/common/static/sageicon.png";
+    logo64 = "${sage-src}/src/doc/common/static/sageicon.png";
   };
 
   jupyter-kernel-specs = pkgs.jupyter-kernel.create {
diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 16ff02bcafa5..749999e2ce2a 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -99,6 +99,9 @@ stdenv.mkDerivation rec {
     "-p1"
   ];
 
+  # harmless broken symlinks to (not) generated files used by sage-the-distro
+  dontCheckForBrokenSymlinks = true;
+
   postPatch = ''
     # Make sure sage can at least be imported without setting any environment
     # variables. It won't be close to feature complete though.

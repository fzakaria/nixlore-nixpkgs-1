From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnatcoll-python3: upgrade from Python 3.9 to Python 3.12
Date: Sun, 20 Oct 2024 11:28:51 +0000
Message-ID: <350003.patch.6f1e7c6f158d@nixpkgs.nixlore.dev>
In-Reply-To: <350003@nixpkgs.nixlore.dev>
References: <350003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350003/commits/6f1e7c6f158d6407ddb48108aac0f0a1ca4ed52c
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gnatcoll bindings site suggests using the highest supported Python
version, which is currently 3.10. Additional patches from upstream bump
the support to Python 3.12.
---
 .../development/ada-modules/gnatcoll/bindings.nix | 15 +++++++++++++++
 pkgs/top-level/ada-packages.nix                   |  3 +--
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
index 32d490c1e1ba..47aab8d422d0 100644
--- a/pkgs/development/ada-modules/gnatcoll/bindings.nix
+++ b/pkgs/development/ada-modules/gnatcoll/bindings.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, fetchpatch2
 , gnat
 , gprbuild
 , gnatcoll-core
@@ -42,6 +43,20 @@ stdenv.mkDerivation rec {
     sha256 = "00aakpmr67r72l1h3jpkaw83p1a2mjjvfk635yy5c1nss3ji1qjm";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # Add minimal support for Python 3.11
+      url = "https://github.com/AdaCore/gnatcoll-bindings/commit/cd650de5e3871d514447ec68b6de9fc11eadd062.patch?full_index=1";
+      hash = "sha256-bJOTDMTsmXIAkzKpZyaM//+DGnqEA1W5e/RCIRtbf4Y=";
+    })
+    (fetchpatch2 {
+      # distutils has been removed in Python 3.12
+      url = "https://github.com/AdaCore/gnatcoll-bindings/commit/2c128911ecd0a7245a5691f6659f6533890c660b.patch?full_index=1";
+      hash = "sha256-n0zk3ZD3pRQqaN+0kjuC51zEdtE5nVF8FDxPQuEqA+c=";
+      excludes = [ ".gitlab-ci.yml" ];
+    })
+  ];
+
   nativeBuildInputs = [
     gprbuild
     gnat
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index 2d3d0c4dc3fa..4225dc55cfe0 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -28,7 +28,7 @@ makeScopeWithSplicing' {
     gnatcoll-iconv    = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "iconv"; };
     gnatcoll-lzma     = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "lzma"; };
     gnatcoll-omp      = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "omp"; };
-    gnatcoll-python3  = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "python3"; python3 = pkgs.python39; };
+    gnatcoll-python3  = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "python3"; };
     gnatcoll-readline = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "readline"; };
     gnatcoll-syslog   = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "syslog"; };
     gnatcoll-zlib     = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "zlib"; };
@@ -42,4 +42,3 @@ makeScopeWithSplicing' {
     gnatinspect       = self.callPackage ../development/ada-modules/gnatcoll/db.nix { component = "gnatinspect"; };
   });
 }
-

From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pcl: limit libopenmp dependency to Clang
Date: Wed, 15 Jan 2025 01:49:24 +0000
Message-ID: <373913.patch.3c9253463973@nixpkgs.nixlore.dev>
In-Reply-To: <373913@nixpkgs.nixlore.dev>
References: <373913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373913/commits/3c9253463973a5fdba463265dcfc9cc2c515b145
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcl/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index cd99ff04647c..f57975508c8e 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-UCuQMWGwe+YxeGj0Y6m5IT58NW2lAWN5RqyZnvyFSr4=";
   };
 
+  strictDeps = true;
+
   # remove attempt to prevent (x86/x87-specific) extended precision use
   # when SSE not detected
   postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
@@ -59,8 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpcap
     libsForQt5.qtbase
     libusb1
-    llvmPackages.openmp
-  ];
+  ] ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
   propagatedBuildInputs = [
     boost

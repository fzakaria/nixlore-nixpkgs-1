From: "Lutz Berger" <lutz.berger@airbus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] umdoc: 0.3.0 -> 0.3.0-1
Date: Mon, 14 Oct 2024 05:39:01 +0000
Message-ID: <348445.patch.dcdcfb56d144@nixpkgs.nixlore.dev>
In-Reply-To: <348445@nixpkgs.nixlore.dev>
References: <348445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348445/commits/dcdcfb56d14468795c3ee21253ae551bddd321cc
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bugfix: Fontconfig error: No writable cache directories
export HOME to allow writable cache directory
---
 pkgs/tools/typesetting/umdoc/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix          | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/umdoc/default.nix b/pkgs/tools/typesetting/umdoc/default.nix
index 404161dfeaa4..72526dff6d85 100644
--- a/pkgs/tools/typesetting/umdoc/default.nix
+++ b/pkgs/tools/typesetting/umdoc/default.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   name = "umdoc";
-  version = "0.3.0";
+  version = "0.3.0-1";
   src = fetchGit {
 	url = "https://github.com/craflin/umdoc.git";
    	ref = "master";
@@ -17,6 +17,7 @@ stdenv.mkDerivation {
      sed -i -e 's$include(CDeploy)$$' CMakeLists.txt
      head -n 42 CMakeLists.txt > tmp.txt
      mv tmp.txt CMakeLists.txt
+     export HOME=$(pwd)
   '';
   buildPhase =''
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfe1b3d7c7e1..19fc68995ac7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40497,4 +40497,6 @@ with pkgs;
   dillo = callPackage ../by-name/di/dillo/package.nix {
     fltk = fltk13;
   };
+ 
+  umdoc = callPackage ../tools/typesetting/umdoc {};
 }

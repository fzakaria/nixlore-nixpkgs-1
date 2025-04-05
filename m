From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] meshlab: disable download
Date: Sat, 05 Apr 2025 11:11:28 +0000
Message-ID: <396295.patch.6630a62a862a@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295/commits/6630a62a862acff987cefc0ae352783b424c8eeb
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshlab/package.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
index 9428810296af..952baf725407 100644
--- a/pkgs/by-name/me/meshlab/package.nix
+++ b/pkgs/by-name/me/meshlab/package.nix
@@ -33,6 +33,26 @@ let
     tag = "v2.6.3";
     hash = "sha256-IyezvHzgLRyc3z8HdNsQMqDEhP+Ytw0stFNak3C8lTo=";
   };
+
+  downloads = [
+    "DLL_EMBREE"
+    "SOURCE_BOOST"
+    "SOURCE_CGAL"
+    "SOURCE_EMBREE"
+    "SOURCE_LEVMAR"
+    "SOURCE_LIB3DS"
+    "SOURCE_LIBE57"
+    "SOURCE_LIBIGL"
+    "SOURCE_MUPARSER"
+    "SOURCE_NEXUS"
+    "SOURCE_OPENCTM"
+    "SOURCE_QHULL"
+    "SOURCE_STRUCTURE_SYNTH"
+    "SOURCE_TINYGLTF"
+    "SOURCE_U3D"
+    "SOURCE_XERCE"
+  ];
+  cmakeFlagsDisallowDownload = lib.map (x: "-DMESHLAB_ALLOW_DOWNLOAD_${x}=OFF") downloads;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "meshlab";
@@ -96,7 +116,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DVCGDIR=${vcg.src}"
-  ];
+  ]
+  ++ cmakeFlagsDisallowDownload;
 
   postFixup = ''
     patchelf --add-needed $out/lib/meshlab/libmeshlab-common.so $out/bin/.meshlab-wrapped

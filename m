From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-slicer: fix build with GCC 14
Date: Thu, 05 Dec 2024 20:30:18 +0000
Message-ID: <362194.patch.4ad5c04d32ae@nixpkgs.nixlore.dev>
In-Reply-To: <362194@nixpkgs.nixlore.dev>
References: <362194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362194/commits/4ad5c04d32ae210384e812268e093cfb6415f2f0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/prusa-slicer/default.nix             |  3 ++-
 .../misc/prusa-slicer/meshboolean-const.patch | 19 -------------------
 .../misc/prusa-slicer/super-slicer.nix        |  8 ++++++--
 3 files changed, 8 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/applications/misc/prusa-slicer/meshboolean-const.patch

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 34c34d274eb8..eb58f2f0c2f6 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -91,7 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # required for GCC 14
-  postPatch = ''
+  # (not applicable to super-slicer fork)
+  postPatch = lib.optionalString (finalAttrs.pname == "prusa-slicer") ''
     substituteInPlace src/libslic3r/Arrange/Core/DataStoreTraits.hpp \
       --replace-fail \
       "WritableDataStoreTraits<ArrItem>::template set" \
diff --git a/pkgs/applications/misc/prusa-slicer/meshboolean-const.patch b/pkgs/applications/misc/prusa-slicer/meshboolean-const.patch
deleted file mode 100644
index 7013314779d4..000000000000
--- a/pkgs/applications/misc/prusa-slicer/meshboolean-const.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/src/libslic3r/MeshBoolean.cpp b/src/libslic3r/MeshBoolean.cpp
-index 31fdc35..32acbf8 100644
---- a/src/libslic3r/MeshBoolean.cpp
-+++ b/src/libslic3r/MeshBoolean.cpp
-@@ -147,12 +147,12 @@ template<class _Mesh> TriangleMesh cgal_to_triangle_mesh(const _Mesh &cgalmesh)
-     const auto &vertices = cgalmesh.vertices();
-     int vsize = int(vertices.size());
- 
--    for (auto &vi : vertices) {
-+    for (const auto &vi : vertices) {
-         auto &v = cgalmesh.point(vi); // Don't ask...
-         its.vertices.emplace_back(to_vec3f(v));
-     }
- 
--    for (auto &face : faces) {
-+    for (const auto &face : faces) {
-         auto vtc = cgalmesh.vertices_around_face(cgalmesh.halfedge(face));
- 
-         int i = 0;
diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
index 5e3bc69ebec7..358dc6781a45 100644
--- a/pkgs/applications/misc/prusa-slicer/super-slicer.nix
+++ b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
@@ -16,7 +16,6 @@ let
       ];
       hash = "sha256-v0q2MhySayij7+qBTE5q01IOq/DyUcWnjpbzB/AV34c=";
     })
-    ./meshboolean-const.patch
     # Drop if this fix gets merged upstream
     (fetchpatch {
       url = "https://github.com/supermerill/SuperSlicer/commit/fa7c545efa5d1880cf24af32083094fc872d3692.patch";
@@ -55,13 +54,18 @@ let
 
     # - wxScintilla is not used on macOS
     # - Partially applied upstream changes cause a bug when trying to link against a nonexistent libexpat
-    prePatch = super.prePatch + ''
+    postPatch = super.postPatch + ''
       substituteInPlace src/CMakeLists.txt \
         --replace "scintilla" "" \
         --replace "list(APPEND wxWidgets_LIBRARIES libexpat)" "list(APPEND wxWidgets_LIBRARIES EXPAT::EXPAT)"
 
       substituteInPlace src/libslic3r/CMakeLists.txt \
         --replace "libexpat" "EXPAT::EXPAT"
+
+      # fixes GCC 14 error
+      substituteInPlace src/libslic3r/MeshBoolean.cpp \
+        --replace-fail 'auto &face' 'auto face' \
+        --replace-fail 'auto &vi' 'auto vi'
     '';
 
     # We don't need PS overrides anymore, and gcode-viewer is embedded in the binary.

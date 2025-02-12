From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: fix gcode viewer desktop file
Date: Wed, 12 Feb 2025 11:14:39 +0000
Message-ID: <381430.patch.c550aab8093f@nixpkgs.nixlore.dev>
In-Reply-To: <381430@nixpkgs.nixlore.dev>
References: <381430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381430/commits/c550aab8093ff8368369818dc95f221a8d122645
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index da47982cf58b..63c490bde0eb 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -91,13 +91,16 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  # required for GCC 14
+  # Patch required for GCC 14.
   # (not applicable to super-slicer fork)
+  # Make Gcode viewer open newer bgcode files.
   postPatch = lib.optionalString (finalAttrs.pname == "prusa-slicer") ''
     substituteInPlace src/slic3r-arrange/include/arrange/DataStoreTraits.hpp \
       --replace-fail \
       "WritableDataStoreTraits<ArrItem>::template set" \
       "WritableDataStoreTraits<ArrItem>::set"
+    substituteInPlace src/platform/unix/PrusaGcodeviewer.desktop \
+      --replace-fail 'MimeType=text/x.gcode;' 'MimeType=application/x-bgcode;text/x.gcode;'
   '';
 
   nativeBuildInputs = [
@@ -202,6 +205,17 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/share/pixmaps/"
     ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer.png" "$out/share/pixmaps/PrusaSlicer.png"
     ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer-gcodeviewer_192px.png" "$out/share/pixmaps/PrusaSlicer-gcodeviewer.png"
+
+    mkdir -p "$out"/share/mime/packages
+    cat << EOF > "$out"/share/mime/packages/prusa-gcode-viewer.xml
+    <?xml version="1.0" encoding="UTF-8"?>
+    <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+      <mime-type type="application/x-bgcode">
+        <comment xml:lang="en">Binary G-code file</comment>
+        <glob pattern="*.bgcode"/>
+      </mime-type>
+    </mime-info>
+    EOF
   '';
 
   preFixup = ''
@@ -231,6 +245,7 @@ stdenv.mkDerivation (finalAttrs: {
       maintainers = with maintainers; [
         tweber
         tmarkus
+        fliegendewurst
       ];
       platforms = platforms.unix;
     }

From: "polygon" <polygon@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwig-studio: Add wrapper to fix onset and beat detection
Date: Fri, 29 Nov 2024 19:10:09 +0000
Message-ID: <360198.patch.9d0f1281e434@nixpkgs.nixlore.dev>
In-Reply-To: <360198@nixpkgs.nixlore.dev>
References: <360198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360198/commits/9d0f1281e43442a40307a25a3b947bc5abfa997b
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bitwig-studio/bitwig-studio5.nix    |  2 +-
 .../audio/bitwig-studio/bitwig-wrapper.nix    | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++-
 3 files changed, 50 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index 6853b44e8e51..3e31c770d183 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -28,7 +28,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "bitwig-studio";
+  pname = "bitwig-studio-unwrapped";
   version = "5.2.7";
 
   src = fetchurl {
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix b/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix
new file mode 100644
index 000000000000..b07cf40a2908
--- /dev/null
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  bubblewrap,
+  mktemp,
+  writeShellScript,
+  bitwig-studio-unwrapped,
+}:
+stdenv.mkDerivation {
+  inherit (bitwig-studio-unwrapped) version;
+
+  pname = "bitwig-studio";
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontPatchELF = true;
+  dontStrip = true;
+
+  installPhase =
+    let
+      wrapper = writeShellScript "bitwig-studio" ''
+        set -e
+
+        echo "Creating temporary directory"
+        TMPDIR=$(${mktemp}/bin/mktemp --directory)
+        echo "Temporary directory: $TMPDIR"
+        echo "Copying default Vamp Plugin settings"
+        cp -r ${bitwig-studio-unwrapped}/libexec/resources/VampTransforms $TMPDIR
+        echo "Changing permissions to be writable"
+        chmod -R u+w $TMPDIR/VampTransforms
+
+        echo "Starting Bitwig Studio in Bubblewrap Environment"
+        ${bubblewrap}/bin/bwrap --bind / / --bind $TMPDIR/VampTransforms ${bitwig-studio-unwrapped}/libexec/resources/VampTransforms ${bitwig-studio-unwrapped}/bin/bitwig-studio || true
+
+        echo "Bitwig exited, removing temporary directory"
+        rm -rf $TMPDIR
+      '';
+    in
+    ''
+      mkdir -p $out/bin
+      cp ${wrapper} $out/bin/bitwig-studio
+      cp -r ${bitwig-studio-unwrapped}/share $out
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e90d1208feff..db0b23044589 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13405,10 +13405,14 @@ with pkgs;
   bitwig-studio4 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio4.nix {
     libjpeg = libjpeg8;
   };
-  bitwig-studio5 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio5.nix {
+  bitwig-studio5-unwrapped =  callPackage ../applications/audio/bitwig-studio/bitwig-studio5.nix {
     libjpeg = libjpeg8;
   };
 
+  bitwig-studio5 = callPackage ../applications/audio/bitwig-studio/bitwig-wrapper.nix {
+    bitwig-studio-unwrapped = bitwig-studio5-unwrapped;
+  };
+
   bitwig-studio = bitwig-studio5;
 
   blackbox = callPackage ../applications/version-management/blackbox {

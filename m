From: "TessyJames28" <tessyjames28@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvlc: fixed nonderterministic issue with plugins.dat
Date: Mon, 07 Apr 2025 11:12:08 +0000
Message-ID: <396799.patch.ac4ae0d839ac@nixpkgs.nixlore.dev>
In-Reply-To: <396799@nixpkgs.nixlore.dev>
References: <396799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396799/commits/ac4ae0d839acf4f462a2487f4b682e82b799d976
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 38bb14b8b89c..f0b2c197e572 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -296,6 +296,44 @@ stdenv.mkDerivation (finalAttrs: {
   # Given in EXTRA_DIST, but not in install-data target
   postInstall = ''
     cp -R share/hrtfs $out/share/vlc
+
+    # function to create a deterministic plugin.dat file by sorting content
+    generate_deterministic_plugin_dat() {
+      PLUGINS_DIR="$out/lib/vlc/plugins"
+      TEMP_DIR=$(mktemp -d)
+
+      # sort plugin by creating mirrored directory structure
+      for dir in "$PLUGINS_DIR"/*; do
+        if [ -d "$dir" ]; then
+          subdir_name=$(basename "$dir")
+          mkdir -p "$TEMP_DIR/$subdir_name"
+
+          # Create sorted symlinks for plugins to preserve filesystem traveral
+          # control and any internal dependecies
+          find "$dir" -maxdepth 1 -name "*.so" | sort | while read plugin; do
+            ln -sf "$plugin" "$TEMP_DIR/$subdir_name/$(basename "$plugin")"
+          done
+        fi
+      done
+
+      # Generate plugins.dat with the sorted plugin struture
+      VLC_CACHE_GEN=${
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then "$out" else pkgsBuildBuild.libvlc
+      }/lib/vlc/vlc-cache-gen
+
+      # created plugins.dat.new in /tmp/ to avoid nix permission error stopping it from creating the file
+      tmp_output=$(mktemp /tmp/plugins.dat.XXXX)
+      $VLC_CACHE_GEN $TEMP_DIR $tmp_output
+
+      # Replace the original Plugins.dat
+      cp $tmp_output $PLUGINS_DIR/plugins.dat
+
+      # clean up
+      rm -rd "$TEMP_DIR"
+    }
+
+    # call the function
+    generate_deterministic_plugin_dat "$out"
   '';
 
   preFixup = ''

From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] fetchdeb: init
Date: Mon, 25 Nov 2024 23:30:10 +0000
Message-ID: <359152.patch.bdeea0ad9e8a@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/bdeea0ad9e8a3e9af654d00a0c120c8f2caf3e74
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdeb/default.nix | 67 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/build-support/fetchdeb/default.nix

diff --git a/pkgs/build-support/fetchdeb/default.nix b/pkgs/build-support/fetchdeb/default.nix
new file mode 100644
index 000000000000..a948c3316af1
--- /dev/null
+++ b/pkgs/build-support/fetchdeb/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchurl,
+  dpkg,
+}:
+
+args:
+
+let
+  basename = builtins.baseNameOf (args.url or (lib.head args.urls));
+  name = args.name or (
+    if lib.match ".*\\.deb$" basename != null
+    then lib.substring 0 (lib.stringLength basename - 4) basename
+    else basename
+  );
+in
+fetchurl (
+  args
+  // {
+    inherit name;
+    nativeBuildInputs = [ dpkg ];
+    downloadToTemp = true;
+    recursiveHash = true;
+    postFetch = ''
+      # Step 1: Unpack and extract
+      dpkg-deb -x $downloadedFile $out
+
+      # Step 2: Fix dangling symlinks
+      find "$out" -type l | while read -r symlink; do
+        target=$(readlink "$symlink")
+        
+        # Skip if the symlink is not dangling
+        if [ -e "$symlink" ]; then
+          continue
+        fi
+
+        echo "Dangling symlink: $symlink -> $target"
+
+        # Try resolving with parent directories as potential roots
+        current_dir=$(dirname "$symlink")
+        while [ "$current_dir" != "/" ]; do
+          new_target="$current_dir/$target"
+          if [ -e "$new_target" ]; then
+            # Calculate a relative path from the symlink's directory to the resolved target
+            relative_target=$(realpath --relative-to="$(dirname "$symlink")" "$new_target")
+            echo "Resolved to: $symlink -> $relative_target"
+
+            # Replace the symlink with the resolved relative path
+            ln -sf "$relative_target" "$symlink"
+            break
+          fi
+          current_dir=$(dirname "$current_dir") # Move to the parent directory
+        done
+
+        # If unresolved, delete the symlink
+        if [ ! -e "$symlink" ]; then
+          echo "Unable to resolve: $symlink"
+          rm $symlink
+        fi
+      done
+
+      # Step 3: Fix permissions
+      find $out -exec chmod ugo+rX {} +
+      find $out -exec chmod ugo-ws {} +
+    '';
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f49620f8615..4b1a158868c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -654,6 +654,8 @@ with pkgs;
 
   fetchPypiLegacy = callPackage ../build-support/fetchpypilegacy { };
 
+  fetchdeb = callPackage ../build-support/fetchdeb { };
+
   resolveMirrorURLs = {url}: fetchurl {
     showURLs = true;
     inherit url;

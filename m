From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] fetchrpm: init
Date: Mon, 25 Nov 2024 23:30:11 +0000
Message-ID: <359152.patch.450bc21a1ce5@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/450bc21a1ce5528e7a1a086e0deacb1d7b702527
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchrpm/default.nix | 78 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/build-support/fetchrpm/default.nix

diff --git a/pkgs/build-support/fetchrpm/default.nix b/pkgs/build-support/fetchrpm/default.nix
new file mode 100644
index 000000000000..76513799e747
--- /dev/null
+++ b/pkgs/build-support/fetchrpm/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  fetchurl,
+  rpm,
+  cpio,
+}:
+
+args:
+
+let
+  basename = builtins.baseNameOf (args.url or (lib.head args.urls));
+  name = args.name or (
+    if lib.match ".*\\.rpm$" basename != null
+    then lib.substring 0 (lib.stringLength basename - 4) basename
+    else basename
+  );
+in
+fetchurl (
+  args
+  // {
+    inherit name;
+    nativeBuildInputs = [
+      rpm
+      cpio
+    ];
+    downloadToTemp = true;
+    recursiveHash = true;
+    postFetch = ''
+      mkdir -p $out
+
+      # Step 1: Extract rpm
+      pushd $out
+      rpm2cpio $downloadedFile | cpio -idmv
+      popd
+
+      # Step 2: Decompress
+      find $out -type f \( -iname "*.tar" -o -iname "*.tar.gz" -o -iname "*.tar.xz" -o -iname "*.tar.bz2" -o -iname "*.tar.zst" \) -exec sh -c 'for archive; do tar -xf "$archive" -C "$(dirname "$archive")"; done' sh {} +
+
+      # Step 3: Fix dangling symlinks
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
+            new_target="$current_dir/$target"
+            if [ -e "$new_target" ]; then
+                # Calculate a relative path from the symlink's directory to the resolved target
+                relative_target=$(realpath --relative-to="$(dirname "$symlink")" "$new_target")
+                echo "Resolved to: $symlink -> $relative_target"
+
+                # Replace the symlink with the resolved relative path
+                ln -sf "$relative_target" "$symlink"
+                break
+            fi
+            current_dir=$(dirname "$current_dir") # Move to the parent directory
+        done
+
+        # If unresolved, delete the symlink
+        if [ ! -e "$symlink" ]; then
+          echo "Unable to resolve: $symlink"
+          rm $symlink
+        fi
+      done
+
+      # Step 4: Fix permissions
+      find $out -exec chmod ugo+rX {} +
+      find $out -exec chmod ugo-ws {} +
+    '';
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b1a158868c9..ba7e988a8eee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -656,6 +656,8 @@ with pkgs;
 
   fetchdeb = callPackage ../build-support/fetchdeb { };
 
+  fetchrpm = callPackage ../build-support/fetchrpm { };
+
   resolveMirrorURLs = {url}: fetchurl {
     showURLs = true;
     inherit url;

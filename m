From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/ec2-metadata-fetcher: add bzip2 user-data decompression
Date: Wed, 21 Feb 2024 03:32:50 +0000
Message-ID: <290346.patch.45d8ed8f4ec7@nixpkgs.nixlore.dev>
In-Reply-To: <290346@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346/commits/45d8ed8f4ec758b6a3240305518383ef88775c30
X-GitHub-Login: johnnywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor try_decompress to use a decompress_cmd variable, making it
straightforward to add new compression formats. Add bzip2 support
and a corresponding NixOS test.
---
 nixos/modules/virtualisation/amazon-image.nix |  1 +
 .../virtualisation/ec2-metadata-fetcher.sh    | 22 ++++++++++---------
 nixos/tests/ec2-image.nix                     |  5 +++++
 3 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 5d582e130fc3..73d8723e452f 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -97,6 +97,7 @@ in
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       path = with pkgs; [
+        bzip2
         curl
         file
         gzip
diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index dcdd99ca6b38..49db37c09b8d 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -62,22 +62,24 @@ get_imds() {
 }
 
 try_decompress() {
-  local temp ftype
+  local temp ftype decompress_cmd
   if [ ! -s "$1" ]; then
     return
   fi
   ftype=$(file --brief "$1")
   case $ftype in
-    gzip*)
-      echo "decompressing: $1"
-      temp=$(mktemp)
-      if zcat "$1" > "$temp"; then
-        mv "$temp" "$1"
-      else
-        echo "failed to decompress: $1"
-        rm -f "$temp"
-      fi
+    gzip*)  decompress_cmd=zcat ;;
+    bzip2*) decompress_cmd=bzcat ;;
+    *)      return ;;
   esac
+  echo "decompressing: $1"
+  temp=$(mktemp)
+  if $decompress_cmd "$1" > "$temp"; then
+    mv "$temp" "$1"
+  else
+    echo "failed to decompress: $1"
+    rm -f "$temp"
+  fi
 }
 
 get_imds -o "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index dcacbf75136f..cfd0b083befb 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -273,6 +273,11 @@ in
             test_data = b"#!/bin/bash\necho gzip-decompression-test\n"
             test_userdata_decompression(machine, user_data_path, gzip_mod.compress(test_data), "gzip")
 
+        with subtest("Decompression of bzip2-compressed user-data"):
+            import bz2
+            test_data = b"#!/bin/bash\necho bzip2-decompression-test\n"
+            test_userdata_decompression(machine, user_data_path, bz2.compress(test_data), "bzip2")
+
     finally:
         machine.shutdown()
         temp_dir.cleanup()

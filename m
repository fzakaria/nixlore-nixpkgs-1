From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/ec2-metadata-fetcher: add zstd user-data decompression
Date: Wed, 21 Feb 2024 03:32:52 +0000
Message-ID: <290346.patch.f3b392af9b51@nixpkgs.nixlore.dev>
In-Reply-To: <290346@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346/commits/f3b392af9b517257b67fefd63977efb120474f93
X-GitHub-Login: johnnywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support decompressing Zstandard-compressed EC2 user data via zstdcat.
Includes a corresponding NixOS test.
---
 nixos/modules/virtualisation/amazon-image.nix        | 1 +
 nixos/modules/virtualisation/ec2-metadata-fetcher.sh | 9 +++++----
 nixos/tests/ec2-image.nix                            | 8 ++++++++
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index ad6bcb30d2b6..b137231a2397 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -103,6 +103,7 @@ in
         gzip
         mktemp
         xz
+        zstd
       ];
       script = builtins.readFile ./ec2-metadata-fetcher.sh;
       serviceConfig.Type = "oneshot";
diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index 9e9ab3cf53d3..9995c74f3ec4 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -68,10 +68,11 @@ try_decompress() {
   fi
   ftype=$(file --brief "$1")
   case $ftype in
-    gzip*)  decompress_cmd=zcat ;;
-    bzip2*) decompress_cmd=bzcat ;;
-    XZ*)    decompress_cmd=xzcat ;;
-    *)      return ;;
+    gzip*)       decompress_cmd=zcat ;;
+    bzip2*)      decompress_cmd=bzcat ;;
+    XZ*)         decompress_cmd=xzcat ;;
+    Zstandard*)  decompress_cmd=zstdcat ;;
+    *)           return ;;
   esac
   echo "decompressing: $1"
   temp=$(mktemp)
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 5cfc663dcedd..cf834383f7b3 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -283,6 +283,14 @@ in
             test_data = b"#!/bin/bash\necho xz-decompression-test\n"
             test_userdata_decompression(machine, user_data_path, lzma.compress(test_data), "xz")
 
+        with subtest("Decompression of zstd-compressed user-data"):
+            test_data = b"#!/bin/bash\necho zstd-decompression-test\n"
+            proc = subprocess.run(
+                ["${hostPkgs.zstd}/bin/zstd", "-c"],
+                input=test_data, capture_output=True, check=True,
+            )
+            test_userdata_decompression(machine, user_data_path, proc.stdout, "zstd")
+
     finally:
         machine.shutdown()
         temp_dir.cleanup()

From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/ec2-metadata-fetcher: add lzip user-data decompression
Date: Wed, 21 Feb 2024 03:32:53 +0000
Message-ID: <290346.patch.d09e847072fc@nixpkgs.nixlore.dev>
In-Reply-To: <290346@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346/commits/d09e847072fc2710de347009c8f8cac6d48a190e
X-GitHub-Login: johnnywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support decompressing lzip-compressed EC2 user data via lzip -dc.
Includes a corresponding NixOS test.
---
 nixos/modules/virtualisation/amazon-image.nix        | 1 +
 nixos/modules/virtualisation/ec2-metadata-fetcher.sh | 1 +
 nixos/tests/ec2-image.nix                            | 8 ++++++++
 3 files changed, 10 insertions(+)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index b137231a2397..1330995524c7 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -101,6 +101,7 @@ in
         curl
         file
         gzip
+        lzip
         mktemp
         xz
         zstd
diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index 9995c74f3ec4..7a8232d14865 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -72,6 +72,7 @@ try_decompress() {
     bzip2*)      decompress_cmd=bzcat ;;
     XZ*)         decompress_cmd=xzcat ;;
     Zstandard*)  decompress_cmd=zstdcat ;;
+    lzip*)       decompress_cmd="lzip -dc" ;;
     *)           return ;;
   esac
   echo "decompressing: $1"
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index cf834383f7b3..b3b78e298d01 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -291,6 +291,14 @@ in
             )
             test_userdata_decompression(machine, user_data_path, proc.stdout, "zstd")
 
+        with subtest("Decompression of lzip-compressed user-data"):
+            test_data = b"#!/bin/bash\necho lzip-decompression-test\n"
+            proc = subprocess.run(
+                ["${hostPkgs.lzip}/bin/lzip", "-c"],
+                input=test_data, capture_output=True, check=True,
+            )
+            test_userdata_decompression(machine, user_data_path, proc.stdout, "lzip")
+
     finally:
         machine.shutdown()
         temp_dir.cleanup()

From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/ec2-metadata-fetcher: harden try_decompress
Date: Wed, 21 Feb 2024 03:32:48 +0000
Message-ID: <290346.patch.cb4dcba4091e@nixpkgs.nixlore.dev>
In-Reply-To: <290346@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346/commits/cb4dcba4091e3258dea6dc27b681b17481990e5b
X-GitHub-Login: johnnywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Declare `ftype` as local to avoid leaking into caller scope
- Skip decompression attempt on empty files
- Clean up temp file on decompression failure
---
 .../modules/virtualisation/ec2-metadata-fetcher.sh  | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index a34b9c2d6f6e..dcdd99ca6b38 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -62,14 +62,21 @@ get_imds() {
 }
 
 try_decompress() {
-  local temp
+  local temp ftype
+  if [ ! -s "$1" ]; then
+    return
+  fi
   ftype=$(file --brief "$1")
   case $ftype in
     gzip*)
       echo "decompressing: $1"
       temp=$(mktemp)
-      zcat "$1" > "$temp"
-      mv "$temp" "$1"
+      if zcat "$1" > "$temp"; then
+        mv "$temp" "$1"
+      else
+        echo "failed to decompress: $1"
+        rm -f "$temp"
+      fi
   esac
 }
 

From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compress-man-pages: optimize, use multiple cores
Date: Wed, 14 May 2025 02:53:10 +0000
Message-ID: <406922.patch.8d022c6c7c57@nixpkgs.nixlore.dev>
In-Reply-To: <406922@nixpkgs.nixlore.dev>
References: <406922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406922/commits/8d022c6c7c575843dec6b9e2c8383ddcb2d23823
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decreases the time spent on gzipping man pages.

Decreases the number of processes launched per file from 2 to 1.
Launches multiple processes in parallel via xargs -P.

The behavior of the hook is unchanged.
gzip -f is now needed to retain the behavior of compressing hardlinkgs.
Previously '-f' was not needed because gzip compressed to stdout.

It removes the check checking if gzip failed, because there os no reason it should ever fail.
Even if it fails we probably want to fix the issue instead of silently not gzipping.
This check has been introduced via c06046e5ef1b2f0a5b0fe243b72a257eaa9033ad.
No comment was given on why it would be necessary.
---
 pkgs/build-support/setup-hooks/compress-man-pages.sh | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
index 0d8a76558026..26059b7d9401 100644
--- a/pkgs/build-support/setup-hooks/compress-man-pages.sh
+++ b/pkgs/build-support/setup-hooks/compress-man-pages.sh
@@ -9,15 +9,9 @@ compressManPages() {
     echo "gzipping man pages under $dir/share/man/"
 
     # Compress all uncompressed manpages.  Don't follow symlinks, etc.
+    # gzip -f is needed to not error out on hard links.
     find "$dir"/share/man/ -type f -a '!' -regex '.*\.\(bz2\|gz\|xz\)$' -print0 \
-        | while IFS= read -r -d $'\0' f
-    do
-        if gzip -c -n "$f" > "$f".gz; then
-            rm "$f"
-        else
-            rm "$f".gz
-        fi
-    done
+        | xargs -0 -n1 -P "$NIX_BUILD_CORES" gzip -f
 
     # Point symlinks to compressed manpages.
     find "$dir"/share/man/ -type l -a '!' -regex '.*\.\(bz2\|gz\|xz\)$' -print0 \

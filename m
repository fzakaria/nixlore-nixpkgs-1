From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compress-man-pages: Parellelise compression
Date: Mon, 10 Feb 2025 17:25:48 +0000
Message-ID: <380948.patch.d3131472eee1@nixpkgs.nixlore.dev>
In-Reply-To: <380948@nixpkgs.nixlore.dev>
References: <380948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380948/commits/d3131472eee1353778753435d949bd634dd3aea4
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/compress-man-pages.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
index 0d8a76558026..bdce45c5630c 100644
--- a/pkgs/build-support/setup-hooks/compress-man-pages.sh
+++ b/pkgs/build-support/setup-hooks/compress-man-pages.sh
@@ -10,14 +10,15 @@ compressManPages() {
 
     # Compress all uncompressed manpages.  Don't follow symlinks, etc.
     find "$dir"/share/man/ -type f -a '!' -regex '.*\.\(bz2\|gz\|xz\)$' -print0 \
-        | while IFS= read -r -d $'\0' f
+        | xargs -0 -n 128 -P "$NIX_BUILD_CORES" -- \
+            "$SHELL" -c 'for f in "$@"
     do
         if gzip -c -n "$f" > "$f".gz; then
             rm "$f"
         else
             rm "$f".gz
         fi
-    done
+    done' --
 
     # Point symlinks to compressed manpages.
     find "$dir"/share/man/ -type l -a '!' -regex '.*\.\(bz2\|gz\|xz\)$' -print0 \

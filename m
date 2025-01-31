From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] separateDebugInfo: don't create broken symlinks
Date: Fri, 31 Jan 2025 16:57:16 +0000
Message-ID: <378316.patch.6a12ab0c22e8@nixpkgs.nixlore.dev>
In-Reply-To: <378316@nixpkgs.nixlore.dev>
References: <378316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378316/commits/6a12ab0c22e87f845306158e3042445f35e1330c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/separate-debug-info.sh | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
index ebc773a49218..9cec77b9b0cd 100644
--- a/pkgs/build-support/setup-hooks/separate-debug-info.sh
+++ b/pkgs/build-support/setup-hooks/separate-debug-info.sh
@@ -43,10 +43,11 @@ _separateDebugInfo() {
             then
                 echo "separate-debug-info: warning: multiple files with build id $id found, overwriting"
             fi
-            $OBJCOPY --only-keep-debug "$i" "$dst/${id:0:2}/${id:2}.debug"
-
-            # Also a create a symlink <original-name>.debug.
-            ln -sfn ".build-id/${id:0:2}/${id:2}.debug" "$dst/../$(basename "$i")"
+            (
+                $OBJCOPY --only-keep-debug "$i" "$dst/${id:0:2}/${id:2}.debug" &&
+                # Also a create a symlink <original-name>.debug.
+                ln -sfn ".build-id/${id:0:2}/${id:2}.debug" "$dst/../$(basename "$i")"
+            )
         ) || rmdir -p "$dst/${id:0:2}"
     done < <(find "$prefix" -type f -print0 | sort -z)
 }

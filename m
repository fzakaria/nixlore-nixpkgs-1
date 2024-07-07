From: "PoweredByPie" <poweredbypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] Resolve _all_ Windows DLL dependencies
Date: Sun, 07 Jul 2024 05:23:45 +0000
Message-ID: <325180.patch.d96f9b6bdc33@nixpkgs.nixlore.dev>
In-Reply-To: <325180@nixpkgs.nixlore.dev>
References: <325180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325180/commits/d96f9b6bdc3377ed52cad28dfd00c5f45513a1ee
X-GitHub-Login: goproslowyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current DLL linker only links direct dependencies of the derivation. Indirect dependencies are sometimes missed.

(cherry picked from commit e72b347c1de252faa7a59b0f72f6997d9b992350)
---
 pkgs/build-support/setup-hooks/win-dll-link.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
index 14594bcba937..2c63dbfb217c 100644
--- a/pkgs/build-support/setup-hooks/win-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/win-dll-link.sh
@@ -68,7 +68,7 @@ linkDLLsInfolder() {
             markFileAsDone "$file"
             if [ ! -e "./$file" ]; then
                 local pathsFound
-                readarray -d '' pathsFound < <(find "${searchPaths[@]}" -name "$file" -type f -print0)
+                readarray -d '' pathsFound < <(find -L "${searchPaths[@]}" -name "$file" -type f -print0)
                 if [ ${#pathsFound[@]} -eq 0 ]; then continue; fi
                 local dllPath
                 dllPath="${pathsFound[0]}"

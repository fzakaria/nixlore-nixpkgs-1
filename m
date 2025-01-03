From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] no-broken-symlinks: exit instead of returning 1 for cleaner log
Date: Fri, 03 Jan 2025 23:35:05 +0000
Message-ID: <370750.patch.ba1297b0d3ef@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750/commits/ba1297b0d3ef7ba992e0d5ffe2712bca71a3b0c2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/no-broken-symlinks.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
index 142a2fca720f..6711e0deace4 100644
--- a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
+++ b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
@@ -47,7 +47,7 @@ noBrokenSymlinks() {
       # If it does, Nix probably won't be able to resolve or track dependencies.
       if [[ $symlinkTarget != "$output" && $symlinkTarget != "$output"/* ]]; then
         nixErrorLog "symlink $path points to target $symlinkTarget, which escapes the current store path $output"
-        return 1
+        exit 1
       fi
     fi
 
@@ -79,7 +79,7 @@ noBrokenSymlinks() {
 
   if ((numDanglingSymlinks > 0 || numReflexiveSymlinks > 0)); then
     nixErrorLog "found $numDanglingSymlinks dangling symlinks and $numReflexiveSymlinks reflexive symlinks"
-    return 1
+    exit 1
   fi
   return 0
 }

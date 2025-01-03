From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] no-broken-symlinks: actually interpolate relative paths
Date: Fri, 03 Jan 2025 23:35:09 +0000
Message-ID: <370750.patch.34539b291caa@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750/commits/34539b291caac26d1c4f944682f54ea0affd37cf
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/no-broken-symlinks.sh | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
index d622322a2747..e4acaa1ec114 100644
--- a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
+++ b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
@@ -40,14 +40,9 @@ noBrokenSymlinks() {
       nixInfoLog "symlink $path points to absolute target $symlinkTarget"
     else
       nixInfoLog "symlink $path points to relative target $symlinkTarget"
-      symlinkTarget="$pathParent/$symlinkTarget"
-
-      # Check to make sure the interpolated target doesn't escape the store path of `output`.
-      # If it does, Nix probably won't be able to resolve or track dependencies.
-      if [[ $symlinkTarget != "$output" && $symlinkTarget != "$output"/* ]]; then
-        nixErrorLog "symlink $path points to target $symlinkTarget, which escapes the current store path $output"
-        exit 1
-      fi
+      # Use --no-symlinks to avoid dereferencing again and --canonicalize-missing to avoid existence
+      # checks at this step (which can lead to infinite recursion).
+      symlinkTarget="$(realpath --no-symlinks --canonicalize-missing "$pathParent/$symlinkTarget")"
     fi
 
     if [[ $path == "$symlinkTarget" ]]; then

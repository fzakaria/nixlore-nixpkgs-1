From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos-rebuild: Improved default file
Date: Sat, 10 Aug 2024 22:40:25 +0000
Message-ID: <333788.patch.1908ad1385b4@nixpkgs.nixlore.dev>
In-Reply-To: <333788@nixpkgs.nixlore.dev>
References: <333788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333788/commits/1908ad1385b4dae62d7c2225d25a39006a9177bc
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, `nixos-rebuild -A foo` would build the `default.nix` in the
current directory, while `nixos-rebuild` without `-A` would not use
file-based building at all.

This difference compared to what `nix-build` would do is confusing.

Furthermore, using `default.nix` is not great, because there's many of
those files all around, and they're almost never for NixOS.

This commit fixes those two issues by:
- Removing support for using `default.nix` as a default when using `--attr`
- If it exists, using the `<nixos-system>` entry in NIX_PATH as the default
- Otherwise, use the `system.nix` file in the current directory or any
  of its parents, if it exists, as a default
- Otherwise, use `/etc/nixos/system.nix` as a default

While `system.nix` could be conflated with the `system` Nixpkgs
argument, there's no practical way for this to cause problems, because
`system` is never specified in a file.

Having this finally allows using `nixos-rebuild` without any arguments
and without any `NIX_PATH` entries, effectively a way to declaratively
use NixOS from just /etc/nixos!
---
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 03b39610ca6a..f2957b719065 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -35,7 +35,7 @@ remoteSudo=
 verboseScript=
 noFlake=
 attr=
-buildFile=default.nix
+buildFile=
 buildingFile=
 installBootloader=
 json=
@@ -373,6 +373,39 @@ if [[ -n $buildingFile && -n $flake ]]; then
     exit 1
 fi
 
+# Finds a specific file in a directory or its parents
+findInParents() {
+    local dir=$1
+    local filename=$2
+    while [[ ! -f "$dir/$filename" ]] && [[ "$dir" != / ]]; do
+        dir=$(dirname "$dir")
+    done
+    if [[ -f "$dir/$filename" ]]; then
+        echo "$dir/$filename"
+    else
+        return 1
+    fi
+}
+
+# Default build file if none is specified in the arguments
+if [[ -z $buildFile ]]; then
+    # From NIX_PATH
+    if ! buildFile=$(runCmd nix-instantiate --find-file nixos-system 2>/dev/null); then
+        # From system.nix up from the current directory
+        if ! buildFile=$(findInParents "$PWD" system.nix); then
+            # Hardcoded to /etc/nixos/system.nix
+            if [[ -f "/etc/nixos/system.nix" ]]; then
+                buildFile=/etc/nixos/system.nix
+            fi
+        fi
+    fi
+fi
+
+if [[ -n $attr && -z $buildFile ]]; then
+    log "error: '--attr' cannot be used without '--file', a 'nixos-system' entry in 'NIX_PATH', or '/etc/nixos/system.nix' existing"
+    exit 1
+fi
+
 # If ‘--upgrade’ or `--upgrade-all` is given,
 # run ‘nix-channel --update nixos’.
 if [[ -n $upgrade && -z $_NIXOS_REBUILD_REEXEC && -z $flake ]]; then

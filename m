From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nix: fix update script to also update fallback paths
Date: Fri, 28 Mar 2025 01:20:48 +0000
Message-ID: <393880.patch.4486a20f3989@nixpkgs.nixlore.dev>
In-Reply-To: <393880@nixpkgs.nixlore.dev>
References: <393880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393880/commits/4486a20f3989b090939b6c9b07120a8d27babeb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a253526049490022b3d8036f1f5296b12e7654c5)
---
 pkgs/tools/package-management/nix/update-all.sh | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/update-all.sh b/pkgs/tools/package-management/nix/update-all.sh
index 916e8122799f..a2b459e67e7f 100755
--- a/pkgs/tools/package-management/nix/update-all.sh
+++ b/pkgs/tools/package-management/nix/update-all.sh
@@ -8,6 +8,16 @@ NIXPKGS_DIR=$(readlink -f "$SCRIPT_DIR/../../../..")
 cd "$NIXPKGS_DIR"
 
 nix_versions=$(nix eval --impure --json --expr "with import ./. { config.allowAliases = false; }; builtins.filter (name: builtins.match \"nix_.*\" name != null) (builtins.attrNames nixVersions)" | jq -r '.[]')
+
+for name in $nix_versions; do
+    minor_version=${name#nix_*_}
+    if [[ "$name" = "nix_2_3" ]]; then # not maintained by the nix team
+        continue
+    fi
+
+    nix-update --override-filename "$SCRIPT_DIR/default.nix" --version-regex "(2\\.${minor_version}\..+)" --build --commit "nixVersions.$name"
+done
+
 stable_version_full=$(nix eval --impure --json --expr "with import ./. { config.allowAliases = false; }; nixVersions.stable.version" | jq -r)
 
 # strip patch version
@@ -22,9 +32,9 @@ for name in $nix_versions; do
         curl https://releases.nixos.org/nix/nix-$stable_version_full/fallback-paths.nix > "$NIXPKGS_DIR/nixos/modules/installer/tools/nix-fallback-paths.nix"
         # nix-update will commit the file if it has changed
         git add "$NIXPKGS_DIR/nixos/modules/installer/tools/nix-fallback-paths.nix"
+        git commit -m "nix: update nix-fallback-paths to $stable_version_full"
+        break
     fi
-
-    nix-update --override-filename "$SCRIPT_DIR/default.nix" --version-regex "(2\\.${minor_version}\..+)" --build --commit "nixVersions.$name"
 done
 
 commit_json=$(curl -s https://api.github.com/repos/NixOS/nix/commits/master) # format: 2024-11-01T10:18:53Z

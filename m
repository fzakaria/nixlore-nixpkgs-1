From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] yourkit-java: 2023.9-b107 -> 2023.9-b109
Date: Sat, 30 Dec 2023 23:21:37 +0000
Message-ID: <277811.patch.42f03f3229a8@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/42f03f3229a8da79d54ffea0ec6d989185b776d1
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yourkit-java/update.sh | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yo/yourkit-java/update.sh b/pkgs/by-name/yo/yourkit-java/update.sh
index 12fa621f27e6..6794bfce57e1 100755
--- a/pkgs/by-name/yo/yourkit-java/update.sh
+++ b/pkgs/by-name/yo/yourkit-java/update.sh
@@ -1,12 +1,13 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused gawk nix-prefetch
+#!nix-shell -i bash -p coreutils curl gawk gnused nix-prefetch
 
 set -euo pipefail
 
 ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/package.nix"
+DRV_BASE=package.nix
+NIX_DRV="$ROOT/$DRV_BASE"
 if [[ ! -f "$NIX_DRV" ]]; then
-  echo "ERROR: cannot find default.nix in $ROOT"
+  echo "ERROR: cannot find $DRV_BASE in $ROOT"
   exit 1
 fi
 
@@ -41,6 +42,7 @@ function update_hash () {
 }
 
 version=$(retrieve_latest_version)
+sed -i -e "s|^.*version.*=.*\".*$|  version = \"$version\";|" $NIX_DRV
 for arch in arm64 x64; do
     update_hash $arch $version
 done

From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nix/update.sh: Support nixVersions.git
Date: Mon, 25 Nov 2024 15:57:28 +0000
Message-ID: <359030.patch.242a91f1aca9@nixpkgs.nixlore.dev>
In-Reply-To: <359030@nixpkgs.nixlore.dev>
References: <359030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359030/commits/242a91f1aca9cced1f4e4c65081612df66bff0c3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/update.sh | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/update.sh b/pkgs/tools/package-management/nix/update.sh
index 2f6aa6f7d86c..a894f960bfa1 100755
--- a/pkgs/tools/package-management/nix/update.sh
+++ b/pkgs/tools/package-management/nix/update.sh
@@ -18,6 +18,8 @@ Usage: $0 subdir [OPTIONS]
 Example:
   $0 2_25
 
+  $0 git
+
 EOF
 }
 
@@ -47,20 +49,32 @@ dir_to_version() {
   echo "${dir//_/.}"
 }
 
+dir_to_ref() {
+  local dir="$1"
+  case "$dir" in
+    git)
+      echo refs/heads/master
+      ;;
+
+    *)
+      echo refs/tags/"$(get_minor_tag "$(dir_to_version "$subdir")")"
+      ;;
+  esac
+}
+
 subdir="$1"
 
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
 nixpkgs="$(realpath ../../../../..)"
 
-tag=$(get_minor_tag "$(dir_to_version "$subdir")")
-ref=refs/tags/$tag
+ref="$(dir_to_ref "$subdir")"
 
 mkdir -p "$subdir"
 cd "$subdir"
 
 nix-prefetch-github \
-  --rev $ref \
+  --rev "$ref" \
   --json \
   > source.json \
   NixOS nix

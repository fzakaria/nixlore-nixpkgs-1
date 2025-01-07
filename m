From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] protoc-gen-dart: fix update script
Date: Tue, 07 Jan 2025 11:30:40 +0000
Message-ID: <371758.patch.2e6c14bf8f34@nixpkgs.nixlore.dev>
In-Reply-To: <371758@nixpkgs.nixlore.dev>
References: <371758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371758/commits/2e6c14bf8f34b841992e191458fbe756f364117e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/protoc-gen-dart/update.sh | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/protoc-gen-dart/update.sh b/pkgs/development/tools/protoc-gen-dart/update.sh
index 5bea5f3bea84..888315460c49 100755
--- a/pkgs/development/tools/protoc-gen-dart/update.sh
+++ b/pkgs/development/tools/protoc-gen-dart/update.sh
@@ -5,14 +5,14 @@ set -xeu -o pipefail
 
 PACKAGE_DIR="$(realpath "$(dirname "$0")")"
 cd "$PACKAGE_DIR/.."
-while ! test -f flake.nix; do cd .. ; done
+while ! test -f flake.nix; do cd ..; done
 NIXPKGS_DIR="$PWD"
 
 version="$(
-  list-git-tags --url=https://github.com/google/protobuf.dart \
-  | rg '^protobuf-v(.*)' -r '$1' \
-  | sort --version-sort \
-  | tail -n1
+  list-git-tags --url=https://github.com/google/protobuf.dart |
+    rg '^protoc_plugin-v(.*)' -r '$1' |
+    sort --version-sort |
+    tail -n1
 )"
 
 cd "$NIXPKGS_DIR"
@@ -28,6 +28,6 @@ if ! test -f pubspec.lock; then
   dart pub update
 fi
 
-yq . pubspec.lock > "$PACKAGE_DIR/pubspec.lock.json"
+yq . pubspec.lock >"$PACKAGE_DIR/pubspec.lock.json"
 
 rm -rf "$TMPDIR"

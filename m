From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simple-live-app: add update script
Date: Tue, 14 Jan 2025 15:30:50 +0000
Message-ID: <373760.patch.71e1aa41f458@nixpkgs.nixlore.dev>
In-Reply-To: <373760@nixpkgs.nixlore.dev>
References: <373760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373760/commits/71e1aa41f458bc4d82cf45827b9f329526a04135
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simple-live-app/package.nix |  2 ++
 pkgs/by-name/si/simple-live-app/update.sh   | 34 +++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100755 pkgs/by-name/si/simple-live-app/update.sh

diff --git a/pkgs/by-name/si/simple-live-app/package.nix b/pkgs/by-name/si/simple-live-app/package.nix
index 9186f1f6a5d6..45825c24ca95 100644
--- a/pkgs/by-name/si/simple-live-app/package.nix
+++ b/pkgs/by-name/si/simple-live-app/package.nix
@@ -114,6 +114,8 @@ flutter324.buildFlutterApplication rec {
     --prefix LD_LIBRARY_PATH : "$out/app/simple-live-app/lib"
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Simply Watch Live";
     homepage = "https://github.com/xiaoyaocz/dart_simple_live";
diff --git a/pkgs/by-name/si/simple-live-app/update.sh b/pkgs/by-name/si/simple-live-app/update.sh
new file mode 100755
index 000000000000..8a22cb2fc38d
--- /dev/null
+++ b/pkgs/by-name/si/simple-live-app/update.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p yq nix bash coreutils nix-update common-updater-scripts ripgrep flutter
+
+set -eou pipefail
+
+PACKAGE_DIR="$(realpath "$(dirname "$0")")"
+cd "$PACKAGE_DIR"/..
+while ! test -f flake.nix; do cd ..; done
+NIXPKGS_DIR="$PWD"
+
+latestVersion=$(
+    list-git-tags --url=https://github.com/xiaoyaocz/dart_simple_live |
+        rg '^v(.*)' -r '$1' |
+        sort --version-sort |
+        tail -n1
+)
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; simple-live-app.version or (lib.getVersion simple-live-app)" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "package is up-to-date: $currentVersion"
+    exit 0
+fi
+
+nix-update --version=$latestVersion simple-live-app
+
+export HOME="$(mktemp -d)"
+src="$(nix-build --no-link "$NIXPKGS_DIR" -A simple-live-app.src)"
+TMPDIR="$(mktemp -d)"
+cp --recursive --no-preserve=mode "$src"/* $TMPDIR
+cd "$TMPDIR"/simple_live_app
+flutter pub get
+yq . pubspec.lock >"$PACKAGE_DIR"/pubspec.lock.json
+rm -rf $TMPDIR

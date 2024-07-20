From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] [squashme] finish rename
Date: Sat, 20 Jul 2024 04:35:57 +0000
Message-ID: <328582.patch.c3c71a980930@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582/commits/c3c71a980930ace618d2b3cbec95803ecdfe2b9d
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/linkBS.sh        | 10 ----------
 pkgs/stdenv/freebsd/linkBootstrap.sh | 10 ++++++++++
 2 files changed, 10 insertions(+), 10 deletions(-)
 delete mode 100644 pkgs/stdenv/freebsd/linkBS.sh
 create mode 100644 pkgs/stdenv/freebsd/linkBootstrap.sh

diff --git a/pkgs/stdenv/freebsd/linkBS.sh b/pkgs/stdenv/freebsd/linkBS.sh
deleted file mode 100644
index 19b491d2c3c4..000000000000
--- a/pkgs/stdenv/freebsd/linkBS.sh
+++ /dev/null
@@ -1,10 +0,0 @@
-#!/usr/bin/env bash
-
-for path in $paths; do
-    if ! [ -e "$src/$path" ]; then
-        echo "Error: $path does not exist"
-        exit 1
-    fi
-    mkdir -p $out/$(dirname $path)
-    ln -s $src/$path $out/$path
-done
diff --git a/pkgs/stdenv/freebsd/linkBootstrap.sh b/pkgs/stdenv/freebsd/linkBootstrap.sh
new file mode 100644
index 000000000000..19b491d2c3c4
--- /dev/null
+++ b/pkgs/stdenv/freebsd/linkBootstrap.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env bash
+
+for path in $paths; do
+    if ! [ -e "$src/$path" ]; then
+        echo "Error: $path does not exist"
+        exit 1
+    fi
+    mkdir -p $out/$(dirname $path)
+    ln -s $src/$path $out/$path
+done

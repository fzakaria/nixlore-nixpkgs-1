From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst-full: Typst environment with a full set of Typst packages
Date: Wed, 02 Jul 2025 05:27:24 +0000
Message-ID: <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
In-Reply-To: <421686@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686/commits/e972634fcde1fecce99626e31519dbff6304a735
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst-full/package.nix | 24 ++++++++++++++++++++++++
 pkgs/by-name/ty/typst-full/update.sh   |  8 ++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ty/typst-full/package.nix
 create mode 100755 pkgs/by-name/ty/typst-full/update.sh

diff --git a/pkgs/by-name/ty/typst-full/package.nix b/pkgs/by-name/ty/typst-full/package.nix
new file mode 100644
index 000000000000..0350bc1318ea
--- /dev/null
+++ b/pkgs/by-name/ty/typst-full/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  stdenv,
+  writeShellScript,
+  typst,
+}:
+
+let
+  typstFull = typst.withPackages (
+    tpkgs:
+    builtins.attrValues (
+      lib.filterAttrs (
+        _: maybe_p: builtins.isAttrs maybe_p && lib.hasAttrByPath [ "typstDeps" ] maybe_p
+      ) tpkgs
+    )
+  );
+in
+typstFull.overrideAttrs (
+  finalAttrs: _: {
+    name = "typst-full-${finalAttrs.version}";
+    version = "0-unstable-2025-09-22";
+    passthru.updateScript = ./update.sh;
+  }
+)
diff --git a/pkgs/by-name/ty/typst-full/update.sh b/pkgs/by-name/ty/typst-full/update.sh
new file mode 100755
index 000000000000..e648626c48d5
--- /dev/null
+++ b/pkgs/by-name/ty/typst-full/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix
+
+set -euxo pipefail
+
+maintainers/scripts/update-typst-packages.py --output "pkgs/by-name/ty/typst/typst-packages-from-universe.toml" > /dev/null
+
+sed -i -E "s|(version = \")[^\"]*(\";)|\10-unstable-$(date -u +%F)\2|" pkgs/by-name/ty/typst-full/package.nix

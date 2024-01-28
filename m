From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compressFirmwareXz: rewrite
Date: Sun, 28 Jan 2024 09:28:09 +0000
Message-ID: <284473.patch.ebaa4e124c13@nixpkgs.nixlore.dev>
In-Reply-To: <284473@nixpkgs.nixlore.dev>
References: <284473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284473/commits/ebaa4e124c1325ad291335334a6b500479d8f545
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does a whole bunch of non-trivial path wiggling that's hard to express cleanly in bash,
so express it in Python/pathlib instead.
---
 .../kernel/compress-firmware-xz.nix           | 29 ++++-----
 .../build-support/kernel/compress-firmware.py | 63 +++++++++++++++++++
 2 files changed, 75 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/build-support/kernel/compress-firmware.py

diff --git a/pkgs/build-support/kernel/compress-firmware-xz.nix b/pkgs/build-support/kernel/compress-firmware-xz.nix
index a69b31bb3bd0..a77a0bb901d2 100644
--- a/pkgs/build-support/kernel/compress-firmware-xz.nix
+++ b/pkgs/build-support/kernel/compress-firmware-xz.nix
@@ -1,24 +1,19 @@
-{ runCommand, lib }:
+{ runCommand, lib, python312 }:
 
 firmware:
 
 let
-  args = lib.optionalAttrs (firmware ? meta) { inherit (firmware) meta; };
+  extraArgs = lib.optionalAttrs (firmware ? meta) { inherit (firmware) meta; };
 in
 
-runCommand "${firmware.name}-xz" args ''
-  mkdir -p $out/lib
-  (cd ${firmware} && find lib/firmware -type d -print0) |
-      (cd $out && xargs -0 mkdir -v --)
-  (cd ${firmware} && find lib/firmware -type f -print0) |
-      (cd $out && xargs -0rtP "$NIX_BUILD_CORES" -n1 \
-          sh -c 'xz -9c -T1 -C crc32 --lzma2=dict=2MiB "${firmware}/$1" > "$1.xz"' --)
-  (cd ${firmware} && find lib/firmware -type l) | while read link; do
-      target="$(readlink "${firmware}/$link")"
-      if [ -f $target ]; then
-        ln -vs -- "''${target/^${firmware}/$out}.xz" "$out/$link.xz"
-      else
-        ln -vs -- "''${target/^${firmware}/$out}" "$out/$link"
-      fi
-  done
+runCommand "${firmware.name}-xz" ({
+  nativeBuildInputs = [ python312 ];
+  allowedRequisites = [];
+} // extraArgs) ''
+  python ${./compress-firmware.py} ${firmware}/lib/firmware $out/lib/firmware
+
+  if find $out -xtype l | grep .; then
+    echo "Found dead symlinks!"
+    exit 1
+  fi
 ''
diff --git a/pkgs/build-support/kernel/compress-firmware.py b/pkgs/build-support/kernel/compress-firmware.py
new file mode 100644
index 000000000000..0c76df81036b
--- /dev/null
+++ b/pkgs/build-support/kernel/compress-firmware.py
@@ -0,0 +1,63 @@
+#!/usr/bin/env python3
+import argparse
+import lzma
+import multiprocessing
+import os
+import pathlib
+import shutil
+import typing
+
+
+def compress_one(source: pathlib.Path, destination: pathlib.Path):
+    destination.parent.mkdir(parents=True, exist_ok=True)
+    with source.open("rb") as src, lzma.open(
+        destination, "wb", check=lzma.CHECK_CRC32, preset=lzma.PRESET_EXTREME
+    ) as dst:
+        shutil.copyfileobj(src, dst)
+
+
+def compress_all(items: typing.Iterable[tuple[pathlib.Path, pathlib.Path]]):
+    cores = os.getenv("NIX_BUILD_CORES")
+    if cores is not None:
+        cores = int(cores)
+    multiprocessing.Pool(cores).starmap(compress_one, items, chunksize=16)
+
+
+def main(source: pathlib.Path, destination: pathlib.Path):
+    files_to_compress = {}
+
+    for path in source.rglob("*"):
+        if path.is_file() and not path.is_symlink():
+            out_path = destination / path.relative_to(source)
+            out_path = out_path.with_suffix(out_path.suffix + ".xz")
+            files_to_compress[path] = out_path
+
+    compress_all(files_to_compress.items())
+
+    for path in source.rglob("*"):
+        if path.is_symlink():
+            source_path = path.resolve()
+            if new_path := files_to_compress.get(source_path):
+                target_path = new_path
+                need_suffix = True
+            else:
+                target_path = destination / source_path.relative_to(source)
+                need_suffix = False
+
+            out_path = destination / path.relative_to(source)
+
+            if need_suffix:
+                out_path = out_path.with_suffix(out_path.suffix + ".xz")
+
+            out_path.parent.mkdir(parents=True, exist_ok=True)
+            out_path.symlink_to(target_path.relative_to(out_path.parent, walk_up=True))
+
+
+if __name__ == "__main__":
+    parser = argparse.ArgumentParser()
+    parser.add_argument("source", type=pathlib.Path, help="Source path")
+    parser.add_argument("destination", type=pathlib.Path, help="Destination path")
+    args = parser.parse_args()
+    source = args.source
+    destination = args.destination
+    main(source, destination)

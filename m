From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dockerTools.extractImage: init
Date: Sun, 17 Nov 2024 16:22:20 +0000
Message-ID: <356751.patch.22074e5550d5@nixpkgs.nixlore.dev>
In-Reply-To: <356751@nixpkgs.nixlore.dev>
References: <356751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356751/commits/22074e5550d5f41ac5b80900da02e75efb06ab1f
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/build-support/docker/default.nix      | 21 ++++++++
 pkgs/build-support/docker/extract-image.py | 61 ++++++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/build-support/docker/extract-image.py

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index c19df2937539..d9b40cb82e38 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -174,6 +174,27 @@ rec {
         | cat  # pipe through cat to force-disable progress bar
     '';
 
+  extractImage = {
+    # Packed OCI image from pullImage or buildImage
+    src,
+    name ? src.name,
+    meta ? {},
+    buildInputs ? []
+  } @ args:
+
+  runCommand name (args // {
+    buildInputs = buildInputs ++ [ jq makeWrapper ];
+    meta = meta // {
+      mainProgram = "_nix_entrypoint";
+    };
+    extractScript = writePython3 "extract" { } ./extract-image.py;
+  }) ''
+
+    $extractScript $src $out \
+      --generate-wrapper-args wrapper-args.json \
+      --generate-entrypoint $out/_nix_entrypoint
+  '';
+
   # We need to sum layer.tar, not a directory, hence tarsum instead of nix-hash.
   # And we cannot untar it, because then we cannot preserve permissions etc.
   inherit tarsum; # pkgs.dockerTools.tarsum
diff --git a/pkgs/build-support/docker/extract-image.py b/pkgs/build-support/docker/extract-image.py
new file mode 100644
index 000000000000..7916209264f5
--- /dev/null
+++ b/pkgs/build-support/docker/extract-image.py
@@ -0,0 +1,61 @@
+from pathlib import Path
+from argparse import ArgumentParser
+from tempfile import TemporaryDirectory
+from tarfile import TarFile
+import json
+import shlex
+import stat
+import shutil
+
+parser = ArgumentParser(description="Extracts the layers of a OCI container")
+parser.add_argument("image", type=Path)
+parser.add_argument("output", type=Path)
+parser.add_argument("--generate-wrapper-args", type=Path)
+parser.add_argument("--generate-entrypoint", type=Path)
+
+wrapper_args = []
+
+args = parser.parse_args()
+print('args', args)
+
+with TemporaryDirectory() as td:
+    td = Path(td)
+    with TarFile.open(args.image, 'r') as image:
+        image.extractall(td)
+    manifest = json.loads((td / "manifest.json").read_text())
+    assert len(manifest) == 1
+    manifest = manifest[0]
+    config = json.loads((td / manifest['Config']).read_text())
+    config = config['config']
+    for layer in manifest['Layers']:
+        with TarFile.open(td / layer) as layer:
+            layer.extractall(args.output)
+    print('config', config)
+
+if args.generate_wrapper_args is not None:
+    with args.generate_wrapper_args.open('w') as f:
+        for arg in wrapper_args:
+            print(arg, file=f)
+
+if args.generate_entrypoint is not None:
+    with args.generate_entrypoint.open('w') as f:
+        def write_line(*args):
+            print(*args, file=f)
+        write_line(f"#!/usr/bin/env {shutil.which('bash')}")
+        for env in config['Env']:
+            k, *v = env.split('=')
+            v = '='.join(v)
+            write_line(f"export {k}={shlex.quote(v)}")
+        working_dir = config.get('WorkingDir', '/')
+        write_line(f'cd "{shlex.quote(working_dir)}"')
+        write_line('args=()')
+        for arg in config['Entrypoint']:
+            write_line(f'args+=({shlex.quote(arg)})')
+        write_line('if [[ $# == 0 ]]; then')
+        for arg in config['Cmd']:
+            write_line(f'args+=({shlex.quote(arg)})')
+        write_line('fi')
+        write_line('echo exec "${args[@]}" "$@"')
+        write_line('exec "${args[@]}" "$@"')
+    filename = args.generate_entrypoint
+    filename.chmod(filename.stat().st_mode | stat.S_IEXEC)

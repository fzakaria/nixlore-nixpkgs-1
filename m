From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flet-client-flutter: adjusting the updater to handle the new cases
Date: Sat, 08 Feb 2025 15:55:26 +0000
Message-ID: <380392.patch.f6604f9491c0@nixpkgs.nixlore.dev>
In-Reply-To: <380392@nixpkgs.nixlore.dev>
References: <380392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380392/commits/f6604f9491c0c9cecc837659058d6be1339dfda6
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../fl/flet-client-flutter/git_hashes.json    |  1 +
 .../fl/flet-client-flutter/package.nix        | 20 ++++-----
 .../flet-client-flutter/update-lockfiles.py   | 42 +++++++++++++++++++
 3 files changed, 52 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/fl/flet-client-flutter/git_hashes.json
 create mode 100644 pkgs/by-name/fl/flet-client-flutter/update-lockfiles.py

diff --git a/pkgs/by-name/fl/flet-client-flutter/git_hashes.json b/pkgs/by-name/fl/flet-client-flutter/git_hashes.json
new file mode 100644
index 000000000000..9e26dfeeb6e6
--- /dev/null
+++ b/pkgs/by-name/fl/flet-client-flutter/git_hashes.json
@@ -0,0 +1 @@
+{}
\ No newline at end of file
diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 7bd3d5847bfa..af44df54cb59 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -7,13 +7,13 @@
 , makeWrapper
 , mimalloc
 , orc
-, yq
-, runCommand
+, python3
+, nix
 , gitUpdater
+, nix-prefetch-git
 , mpv-unwrapped
 , libplacebo
 , _experimental-update-script-combinators
-, flet-client-flutter
 , fletTarget ? "linux"
 }:
 
@@ -30,6 +30,8 @@ flutter324.buildFlutterApplication rec {
 
   sourceRoot = "${src.name}/client";
 
+  gitHashes = lib.importJSON ./git_hashes.json;
+
   cmakeFlags = [
     "-DMIMALLOC_LIB=${mimalloc}/lib/mimalloc.o"
   ];
@@ -59,16 +61,12 @@ flutter324.buildFlutterApplication rec {
   ;
 
   passthru = {
-    pubspecSource = runCommand "pubspec.lock.json" {
-        buildInputs = [ yq ];
-        inherit (flet-client-flutter) src;
-      } ''
-      cat $src/client/pubspec.lock | yq > $out
-    '';
-
     updateScript = _experimental-update-script-combinators.sequence [
       (gitUpdater { rev-prefix = "v"; })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "flet-client-flutter.pubspecSource" ./pubspec.lock.json)
+      {
+        command = ["env" "PATH=${lib.makeBinPath [(python3.withPackages (p: [p.pyyaml])) nix-prefetch-git nix]}" "python3" ./update-lockfiles.py ];
+        supportedFeatures = ["silent"];
+      }
     ];
   };
 
diff --git a/pkgs/by-name/fl/flet-client-flutter/update-lockfiles.py b/pkgs/by-name/fl/flet-client-flutter/update-lockfiles.py
new file mode 100644
index 000000000000..cc35d251bd4e
--- /dev/null
+++ b/pkgs/by-name/fl/flet-client-flutter/update-lockfiles.py
@@ -0,0 +1,42 @@
+from argparse import ArgumentParser
+from pathlib import Path
+import json
+import subprocess
+import yaml
+
+THIS_FOLDER = Path(__file__).parent
+FLAKE_DIR = THIS_FOLDER
+while True:
+    assert str(FLAKE_DIR) != '/'
+    if (FLAKE_DIR / "flake.nix").exists():
+        break
+    FLAKE_DIR = FLAKE_DIR.parent
+
+source = Path(subprocess.run(['nix-build', FLAKE_DIR, '-A', 'flet-client-flutter.src', '--no-out-link'], stdout=subprocess.PIPE).stdout.decode('utf-8').strip())
+assert source.is_absolute()
+
+source_pubspec_lock = source / "client" / "pubspec.lock"
+
+output_pubspec = THIS_FOLDER / "pubspec.lock.json"
+output_git_hashes = THIS_FOLDER / "git_hashes.json"
+
+data = yaml.safe_load(source_pubspec_lock.open('r'))
+output_pubspec.write_text(json.dumps(data, indent=2) + "\n")
+
+output_data = {}
+
+def hash_git(package):
+    print(package)
+    resolved_ref = package['resolved-ref']
+    url = package['url']
+    full_output = subprocess.run(['nix-prefetch-git', '--url', url, '--rev', resolved_ref], stdout=subprocess.PIPE).stdout.decode('utf-8')
+    json_output = json.loads(full_output)
+    return json_output['hash']
+
+for name, package in data['packages'].items():
+    if package['source'] != 'git':
+        continue
+    hash = hash_git(package['description'])
+    output_data[name] = hash
+
+output_git_hashes.write_text(json.dumps(output_data, indent=2) + "\n")

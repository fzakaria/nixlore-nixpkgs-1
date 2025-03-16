From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk-cli: init at 1.22.15
Date: Sun, 16 Mar 2025 00:54:54 +0000
Message-ID: <390265.patch.21e0faeb03ad@nixpkgs.nixlore.dev>
In-Reply-To: <390265@nixpkgs.nixlore.dev>
References: <390265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390265/commits/21e0faeb03addf704d24a0ac57d99a95b443e4e6
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk-cli/manifest.json | 21 +++++++
 pkgs/by-name/tr/trunk-cli/package.nix   | 62 +++++++++++++++++++++
 pkgs/by-name/tr/trunk-cli/update.py     | 73 +++++++++++++++++++++++++
 3 files changed, 156 insertions(+)
 create mode 100644 pkgs/by-name/tr/trunk-cli/manifest.json
 create mode 100644 pkgs/by-name/tr/trunk-cli/package.nix
 create mode 100755 pkgs/by-name/tr/trunk-cli/update.py

diff --git a/pkgs/by-name/tr/trunk-cli/manifest.json b/pkgs/by-name/tr/trunk-cli/manifest.json
new file mode 100644
index 000000000000..96be011d04df
--- /dev/null
+++ b/pkgs/by-name/tr/trunk-cli/manifest.json
@@ -0,0 +1,21 @@
+{
+  "version": "1.22.15",
+  "assets": {
+    "x86_64-linux": {
+      "url": "https://trunk.io/releases/1.22.15/trunk-1.22.15-linux-x86_64.tar.gz",
+      "hash": "sha256-OBNYvdUyqSck9/jU/tp75WbzKsneiVNkiy+PnVxCqUE="
+    },
+    "aarch64-linux": {
+      "url": "https://trunk.io/releases/1.22.15/trunk-1.22.15-linux-arm64.tar.gz",
+      "hash": "sha256-0whz+1QWrUJC6j8aWj+sGIOjjJ3de4xK42qhMkNxgXs="
+    },
+    "x86_64-darwin": {
+      "url": "https://trunk.io/releases/1.22.15/trunk-1.22.15-darwin-x86_64.tar.gz",
+      "hash": "sha256-OP3kfmgzH9SPA+LgOW81tO5249nhr/mV5vrUZ5O5HHU="
+    },
+    "aarch64-darwin": {
+      "url": "https://trunk.io/releases/1.22.15/trunk-1.22.15-darwin-arm64.tar.gz",
+      "hash": "sha256-86vME0ZEU0L6Dh4S+Q0T47ZyC9+nHlHjWDKn93GgaYw="
+    }
+  }
+}
diff --git a/pkgs/by-name/tr/trunk-cli/package.nix b/pkgs/by-name/tr/trunk-cli/package.nix
new file mode 100644
index 000000000000..8a1390371271
--- /dev/null
+++ b/pkgs/by-name/tr/trunk-cli/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  testers,
+  trunk-cli,
+  autoPatchelfHook,
+}:
+
+let
+  manifest = lib.importJSON ./manifest.json;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "trunk-cli";
+  version = manifest.version;
+
+  src =
+    let
+      system = stdenv.hostPlatform.system;
+    in
+    fetchurl (manifest.assets.${system} or (throw "Unsupported system: ${system}"));
+
+  # Work around the "unpacker appears to have produced no directories"
+  sourceRoot = ".";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isElf [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isElf [
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D trunk $out/bin/trunk
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = trunk-cli;
+    };
+    updateScript = ./update.py;
+  };
+
+  meta = {
+    homepage = "https://trunk.io/";
+    description = "Developer experience toolkit used to check, test, merge, and monitor code";
+    license = lib.licenses.unfree;
+    platforms = builtins.attrNames manifest.assets;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "trunk";
+  };
+})
diff --git a/pkgs/by-name/tr/trunk-cli/update.py b/pkgs/by-name/tr/trunk-cli/update.py
new file mode 100755
index 000000000000..a241e8ff87bb
--- /dev/null
+++ b/pkgs/by-name/tr/trunk-cli/update.py
@@ -0,0 +1,73 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ ps.httpx ps.socksio ])"
+
+import json
+import os
+import pathlib
+import re
+import subprocess
+
+import httpx
+
+platforms = {
+    "x86_64-linux": "linux-x86_64",
+    "aarch64-linux": "linux-arm64",
+    "x86_64-darwin": "darwin-x86_64",
+    "aarch64-darwin": "darwin-arm64",
+}
+
+
+def main():
+    headers = {}
+    token = os.getenv("GITHUB_TOKEN")
+    if token is not None:
+        headers["Authorization"] = "Bearer {}".format(token)
+
+    resp = httpx.get(
+        "https://trunk.io/releases/latest",
+        headers=headers,
+    )
+
+    version_match = re.search(r"version:\s*(\d+\.\d+\.\d+)", resp.text)
+    if not version_match:
+        raise ValueError("Could not find version in response")
+
+    version = version_match.group(1)
+
+    assets = {
+        "version": version,
+        "assets": {},
+    }
+
+    for k, v in platforms.items():
+        url = f"https://trunk.io/releases/{version}/trunk-{version}-{v}.tar.gz"
+
+        process = subprocess.run(
+            ["nix-prefetch-url", "--type", "sha256", url],
+            capture_output=True,
+            text=True,
+        )
+
+        process.check_returncode()
+
+        process = subprocess.run(
+            ["nix-hash", "--type", "sha256", "--to-sri", process.stdout.rstrip()],
+            capture_output=True,
+            text=True,
+        )
+
+        process.check_returncode()
+
+        hash = process.stdout.rstrip()
+        assets["assets"][k] = {
+            "url": url,
+            "hash": hash,
+        }
+
+    (pathlib.Path(__file__).parent / "manifest.json").write_text(
+        json.dumps(assets, indent=2) + "\n"
+    )
+
+
+if __name__ == "__main__":
+    main()

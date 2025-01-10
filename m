From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] satysfiPackages.mergeSatysfiHash: init
Date: Fri, 10 Jan 2025 04:27:31 +0000
Message-ID: <372555.patch.f5fcb65d7b9c@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555/commits/f5fcb65d7b9c989a51f0bb11a9d301e763b3ae7a
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mergeSatysfiHash/default.nix              | 31 ++++++++++
 .../mergeSatysfiHash/mergeSatysfiHash.py      | 61 +++++++++++++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/satysfi-packages/mergeSatysfiHash/default.nix
 create mode 100644 pkgs/development/satysfi-packages/mergeSatysfiHash/mergeSatysfiHash.py

diff --git a/pkgs/development/satysfi-packages/mergeSatysfiHash/default.nix b/pkgs/development/satysfi-packages/mergeSatysfiHash/default.nix
new file mode 100644
index 000000000000..8afb3c9cebb4
--- /dev/null
+++ b/pkgs/development/satysfi-packages/mergeSatysfiHash/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  python3,
+}:
+stdenv.mkDerivation {
+  name = "mergeSatysfiHash";
+
+  src = ./.;
+
+  dontBuild = true;
+
+  propagatedBuildInputs = [
+    python3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp $src/mergeSatysfiHash.py $out/bin/mergeSatysfiHash
+    patchShebangs $out/bin
+    chmod +x $out/bin/mergeSatysfiHash
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Merge SATySFi hash files";
+    mainProgram = "mergeSatysfiHash";
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
diff --git a/pkgs/development/satysfi-packages/mergeSatysfiHash/mergeSatysfiHash.py b/pkgs/development/satysfi-packages/mergeSatysfiHash/mergeSatysfiHash.py
new file mode 100644
index 000000000000..66932a73af32
--- /dev/null
+++ b/pkgs/development/satysfi-packages/mergeSatysfiHash/mergeSatysfiHash.py
@@ -0,0 +1,61 @@
+#!/usr/bin/env python3
+
+import sys
+import re
+import os
+
+line_pattern = re.compile(
+    r'^\s*"([^"]+)"\s*:\s*<(Single|Collection):\s*(\{.*\})\s*>(,?)\s*$'
+)
+
+def parse_hash_file(path: str) -> dict[str, tuple[str, str]]:
+    mapping = {}
+    if not os.path.exists(path):
+        return mapping
+    with open(path, "r", encoding="utf-8") as f:
+        lines = f.read().splitlines()
+    if len(lines) >= 1 and lines[0].strip() == "{":
+        lines = lines[1:]
+    if len(lines) >= 1 and lines[-1].strip() == "}":
+        lines = lines[:-1]
+    for line in lines:
+        line = line.strip()
+        if not line:
+            continue
+        m = line_pattern.match(line)
+        if not m:
+            continue
+        key = m.group(1)
+        typ = m.group(2)
+        payload = m.group(3)
+        mapping[key] = (typ, payload)
+    return mapping
+
+def write_hash_file(path: str, mapping: dict[str, tuple[str, str]]):
+    items = list(mapping.items())
+    with open(path, "w", encoding="utf-8") as f:
+        f.write("{\n")
+        for i, (key, (typ, payload)) in enumerate(items):
+            comma = "," if i < len(items) - 1 else ""
+            line = f'  "{key}" : <{typ}: {payload}>{comma}\n'
+            f.write(line)
+        f.write("}\n")
+
+def merge_hash_files(old_file: str, new_file: str, out_file: str):
+    old_map = parse_hash_file(old_file)
+    new_map = parse_hash_file(new_file)
+    old_map.update(new_map)
+    write_hash_file(out_file, old_map)
+
+def main():
+    if len(sys.argv) < 4:
+        print("Usage: mergeSatysfiHash OLD_FILE NEW_FILE OUT_FILE")
+        sys.exit(1)
+    old_file = sys.argv[1]
+    new_file = sys.argv[2]
+    out_file = sys.argv[3]
+    merge_hash_files(old_file, new_file, out_file)
+
+if __name__ == "__main__":
+    main()
+

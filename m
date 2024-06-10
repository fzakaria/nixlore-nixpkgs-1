From: "DrakeTDL" <everyone@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stash: add updateScript
Date: Mon, 10 Jun 2024 20:58:04 +0000
Message-ID: <318908.patch.ded6eaf2cae7@nixpkgs.nixlore.dev>
In-Reply-To: <318908@nixpkgs.nixlore.dev>
References: <318908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318908/commits/ded6eaf2cae70218d0218243e3e1757a5a11ec04
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix |  2 +
 pkgs/by-name/st/stash/update.py   | 86 +++++++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100755 pkgs/by-name/st/stash/update.py

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index da44e64e95c5..54a2cd072b35 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = [./update.py (toString ./version.json)];
+
   meta = with lib; {
     description = "Stash is a self-hosted porn app";
     homepage = "https://github.com/stashapp/stash";
diff --git a/pkgs/by-name/st/stash/update.py b/pkgs/by-name/st/stash/update.py
new file mode 100755
index 000000000000..aec6f11840cb
--- /dev/null
+++ b/pkgs/by-name/st/stash/update.py
@@ -0,0 +1,86 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3Packages.requests
+
+import json
+import requests
+import functools
+import subprocess
+import tempfile
+import sys
+
+NAME_TO_PLATFORM_MAP = {
+    "stash-linux": "x86_64-linux",
+    "stash-linux-arm64v8": "aarch64-linux",
+    "stash-macos": "x86_64-darwin",
+}
+
+
+def gen_sri_sha256_hash(file):
+    print(f"Generating hash for {file}")
+    process = subprocess.run(
+        ["nix-hash", "--type", "sha256", "--flat", "--base64", file],
+        capture_output=True,
+    )
+    hash = process.stdout.decode().strip()
+    return f"sha256-{hash}"
+
+
+def download_file_temp(url):
+    with tempfile.NamedTemporaryFile() as file:
+        print(f"Downloading {url} as {file.name}")
+        res = requests.get(url)
+        file.write(res.content)
+        return gen_sri_sha256_hash(file.name)
+
+
+def gen_sources_from_release_assets(version, assets):
+    filtered_assets = [
+        asset
+        for asset in assets
+        if asset["name"] in ["stash-linux", "stash-macos", "stash-linux-arm64v8"]
+    ]
+
+    sources = functools.reduce(
+        lambda acc, curr: acc.update(
+            {
+                NAME_TO_PLATFORM_MAP[curr["name"]]: {
+                    "name": curr["name"],
+                    "hash": download_file_temp(curr["browser_download_url"]),
+                }
+            }
+        )
+        or acc,
+        filtered_assets,
+        {},
+    )
+
+    return {"version": version, "sources": sources}
+
+
+def main():
+    with open(sys.argv[1], mode="r+") as f:
+        current_release = json.load(f)
+
+        latest_release = (
+            requests.get("https://api.github.com/repos/stashapp/stash/releases/latest")
+        ).json()
+        latest_version = latest_release["tag_name"]
+
+        if current_release["version"] == latest_version:
+            print("No new version available.")
+            exit(0)
+
+        current_release.update(
+            gen_sources_from_release_assets(latest_version, latest_release["assets"])
+        )
+
+        f.seek(0)
+        json.dump(current_release, f, indent=2)
+        f.write("\n")
+        f.truncate()
+
+        print(f"Updated to {latest_version}")
+
+
+if __name__ == "__main__":
+    main()

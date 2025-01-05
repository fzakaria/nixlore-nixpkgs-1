From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mrs-update-script: init at 1.0.0
Date: Sun, 05 Jan 2025 23:39:34 +0000
Message-ID: <371294.patch.7f7c9755eb44@nixpkgs.nixlore.dev>
In-Reply-To: <371294@nixpkgs.nixlore.dev>
References: <371294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371294/commits/7f7c9755eb44ad1a75cc2714a76c8474beec3421
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrs-update-script/package.nix | 24 +++++++
 .../mr/mrs-update-script/pyproject.toml       |  6 ++
 .../mr/mrs-update-script/updater/__init__.py  | 65 +++++++++++++++++++
 3 files changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/mr/mrs-update-script/package.nix
 create mode 100644 pkgs/by-name/mr/mrs-update-script/pyproject.toml
 create mode 100644 pkgs/by-name/mr/mrs-update-script/updater/__init__.py

diff --git a/pkgs/by-name/mr/mrs-update-script/package.nix b/pkgs/by-name/mr/mrs-update-script/package.nix
new file mode 100644
index 000000000000..026c7f74960f
--- /dev/null
+++ b/pkgs/by-name/mr/mrs-update-script/package.nix
@@ -0,0 +1,24 @@
+{
+  python3Packages,
+  lib,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "mrs-update-script";
+  version = "1.0.0";
+
+  src = ./.;
+
+  pyproject = true;
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [ python3Packages.beautifulsoup4 ];
+
+  meta = {
+    description = "Updater for Mothers Ruin Software packages";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ andre4ik3 ];
+    mainProgram = "mrs-update-script";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/mr/mrs-update-script/pyproject.toml b/pkgs/by-name/mr/mrs-update-script/pyproject.toml
new file mode 100644
index 000000000000..5973d37515a1
--- /dev/null
+++ b/pkgs/by-name/mr/mrs-update-script/pyproject.toml
@@ -0,0 +1,6 @@
+[project]
+name = "mrs-update-script"
+version = "1.0.0"
+
+[project.scripts]
+mrs-update-script = "updater:main"
diff --git a/pkgs/by-name/mr/mrs-update-script/updater/__init__.py b/pkgs/by-name/mr/mrs-update-script/updater/__init__.py
new file mode 100644
index 000000000000..34241372d3c3
--- /dev/null
+++ b/pkgs/by-name/mr/mrs-update-script/updater/__init__.py
@@ -0,0 +1,65 @@
+import plistlib
+import re
+from base64 import b64encode
+from bs4 import BeautifulSoup
+from sys import argv
+from urllib import request
+
+REGEX_VERSION = re.compile("version = \\\"(.*?)\\\"")
+REGEX_HASH = re.compile("hash = \\\"(.*?)\\\"")
+
+def to_sri_hash(algorithm: str, data: str) -> str:
+    """Converts a hash from an algorithm and hex string to an SRI hash."""
+    data = bytes.fromhex(data)
+    data = b64encode(data)
+    data = data.decode("ascii")
+    return f"{algorithm}-{data}".strip()
+
+
+def get_version(name: str) -> str:
+    """Gets the latest version from the plist file used by the app update checker."""
+    url = f"https://www.mothersruin.com/software/{name}/data/{name}VersionInfo.plist"
+    with request.urlopen(url) as resp:
+        info = plistlib.loads(resp.read())
+    return info["CFBundleShortVersionString"]
+
+
+def get_hash(name: str) -> str:
+    """Gets the latest file hash from the app's download page."""
+    url = f"https://mothersruin.com/software/{name}/update.html"
+    with request.urlopen(url) as resp:
+        html = BeautifulSoup(resp.read(), "html.parser")
+    sha256 = html.find("td", class_="container-sha256")
+    return to_sri_hash("sha256", sha256.string)
+
+
+def update_file(path: str, new_version: str, new_hash: str):
+    """Updates a file with the new version and hash."""
+    with open(path, "r") as fp:
+        contents = fp.read()
+
+    contents = REGEX_VERSION.sub(f"version = \"{new_version}\"", contents)
+    contents = REGEX_HASH.sub(f"hash = \"{new_hash}\"", contents)
+
+    with open(path, "w") as fp:
+        fp.write(contents)
+
+
+def main():
+    name = argv[1]
+    path = argv[2]
+
+    print(f"Updating {name} ({path})")
+
+    new_version = get_version(name)
+    print(f"New version: {new_version}")
+
+    new_hash = get_hash(name)
+    print(f"New hash: {new_hash}")
+
+    update_file(path, new_version, new_hash)
+    print(f"Successfully updated {name}.")
+
+
+if __name__ == "__main__":
+    main()

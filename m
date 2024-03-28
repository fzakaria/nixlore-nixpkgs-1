From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: add python script to automate updates
Date: Thu, 28 Mar 2024 13:18:35 +0000
Message-ID: <299758.patch.b9b76ff6a963@nixpkgs.nixlore.dev>
In-Reply-To: <299758@nixpkgs.nixlore.dev>
References: <299758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299758/commits/b9b76ff6a9631f785dd6892c18ea5acaa0206d75
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Python script to fetch Discord updates
---
 .../discord/discord-updater.py                | 93 +++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/discord/discord-updater.py

diff --git a/pkgs/applications/networking/instant-messengers/discord/discord-updater.py b/pkgs/applications/networking/instant-messengers/discord/discord-updater.py
new file mode 100644
index 000000000000..d9113913a456
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/discord/discord-updater.py
@@ -0,0 +1,93 @@
+"""
+If you make any changes please make sure to format the file with
+"black" https://github.com/psf/black, you do that by running
+black discord-updater.py
+"""
+
+import requests
+import re
+import os
+import json
+
+PLATFORM_LINUX = "x86_64-linux"
+PLATFORM_OSX = "x86_64-darwin"
+VERSION_PATTERN = r"/(\d+\.\d+\.\d+)"
+
+osx_links = {
+    "stable": "https://discord.com/api/download?platform=osx",
+    "ptb": "https://discord.com/api/download/ptb?platform=osx",
+    "canary": "https://discord.com/api/download/canary?platform=osx",
+    "development": "https://discord.com/api/download/development?platform=osx",
+}
+
+linux_links = {
+    "stable": "https://discord.com/api/download?platform=linux&format=tar.gz",
+    "ptb": "https://discord.com/api/download/ptb?platform=linux&format=tar.gz",
+    "canary": "https://discord.com/api/download/canary?platform=linux&format=tar.gz",
+    "development": "https://discord.com/api/download/development?platform=linux&format=tar.gz",
+}
+
+platforms = [(PLATFORM_LINUX, linux_links), (PLATFORM_OSX, osx_links)]
+
+
+# This is not an ideal way to do this, but I'm not aware of a better way
+# BUT if you know a better way to do this, please make a PR
+def fetch_old_version(branch, platform):
+    with open("./default.nix", "r") as f:
+        content = f.read()
+    # e.g: stable = "0.0.46";
+    pattern = re.compile(rf'{branch} = "(\d+\.\d+\.\d+)";')
+    if platform == PLATFORM_LINUX:
+        start_delimiter = "then {"
+        end_delimiter = "} else"
+    else:
+        start_delimiter = "} else {"
+        end_delimiter = "};"
+
+    # Extract the section of the content for the given platform
+    # We split the content on the start delimiter and take the second part ([1])
+    # Then we split that part on the end delimiter and take the first part ([0])
+    content = content.split(start_delimiter)[1].split(end_delimiter)[0]
+    match = re.search(pattern, content)
+    return match.group(1) if match else None
+
+
+def fetch_latest_version(branch_url):
+    # HEAD request to follow the redirect WITHOUT downloading, so we can get latest version
+    response = requests.head(branch_url, allow_redirects=True)
+    if response.status_code != 200:
+        raise ValueError(
+            f"Request to {branch_url} failed with status code {response.status_code}"
+        )
+    match = re.search(VERSION_PATTERN, response.url)
+    if match:
+        return response.url, match.group(1)
+    else:
+        raise ValueError(f"No match found in URL {response.url}")
+
+
+for platform, links in platforms:
+    print(f"\n## Checking updates for {platform} ##\n")
+    for branch, link in links.items():
+        old_version = fetch_old_version(branch, platform)
+        new_version_url, new_version = fetch_latest_version(link)
+
+        if old_version != new_version:
+            result = os.popen(
+                f"nix --extra-experimental-features nix-command store prefetch-file --json --hash-type sha256 {new_version_url}"
+            ).read()
+            sha256_hash = json.loads(result)["hash"]
+            if branch == "stable":
+                print(f"discord: {old_version} -> {new_version} ({sha256_hash})")
+            else:
+                print(
+                    f"discord-{branch}: {old_version} -> {new_version} ({sha256_hash})"
+                )
+        else:
+            if branch == "stable":
+                print(f"No new version for discord. Current version: {old_version}")
+            else:
+                print(
+                    f"No new version for discord-{branch}. Current version: {old_version}"
+                )
+

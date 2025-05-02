From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] gnomeExtensions/update: introduce `--skip-fetch` option
Date: Fri, 02 May 2025 10:01:41 +0000
Message-ID: <403591.patch.183ac16f95d8@nixpkgs.nixlore.dev>
In-Reply-To: <403591@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591/commits/183ac16f95d8ac1e092ac7de1366492333a5818d
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/update-extensions.py     | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 9e9a4a988c55..d5f450c92ac7 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -4,6 +4,7 @@
 import base64
 import json
 import logging
+import argparse
 import subprocess
 import urllib.error
 import urllib.request
@@ -350,14 +351,22 @@ def find_collisions(
 
 def main() -> None:
     logging.basicConfig(level=logging.DEBUG)
+    parser = argparse.ArgumentParser()
+    parser.add_argument(
+        "--skip-fetch",
+        action="store_true",
+        help="Skip fetching extensions. When this option is set, the script does not fetch extensions from the internet, but checks for name collisions.",
+    )
+    args = parser.parse_args()
 
-    processed_extensions = fetch_extensions()
+    if not args.skip_fetch:
+        processed_extensions = fetch_extensions()
 
-    serialize_extensions(processed_extensions)
+        serialize_extensions(processed_extensions)
 
-    logging.info(
-        f"Done. Writing results to extensions.json ({len(processed_extensions)} extensions in total)"
-    )
+        logging.info(
+            f"Done. Writing results to extensions.json ({len(processed_extensions)} extensions in total)"
+        )
 
     with open(updater_dir_path / "extensions.json", "r") as out:
         extensions = json.load(out)

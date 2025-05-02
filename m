From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] gnomeExtensions/update: Make collision calculation independent of fetching
Date: Fri, 02 May 2025 10:01:38 +0000
Message-ID: <403591.patch.6e9a04a6d693@nixpkgs.nixlore.dev>
In-Reply-To: <403591@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591/commits/6e9a04a6d69398254c8e8e1547c0ad663dc87693
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not collect pname → uuid mapping during extension processing.
We will want to do it separately so that we can do it after changing
the set of merged versions without having to re-fetch everything.

Also remove the collision warning. It would only have warned about pname
collisions within a each `gnomeXYExtensions` attribute set but those
sets do not expose extensions by name, so the warning was pointless.

Since we are now iterating on `extensions.json`, we had to transpose the iterations.
---
 .../gnome/extensions/update-extensions.py     | 41 +++++--------------
 1 file changed, 11 insertions(+), 30 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index c3af7014ca1c..29139723c8d4 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -35,14 +35,6 @@ ShellVersion = str
 Uuid = str
 ExtensionVersion = int
 
-# Keep track of all names that have been used till now to detect collisions.
-# This works because we deterministically process all extensions in historical order
-# The outer dict level is the shell version, as we are tracking duplicates only per same Shell version.
-# key: shell version, value: dict with key: pname, value: list of UUIDs with that pname
-package_name_registry: dict[ShellVersion, dict[PackageName, list[Uuid]]] = {}
-for shell_version in supported_versions.keys():
-    package_name_registry[shell_version] = {}
-
 updater_dir_path = Path(__file__).resolve().parent
 
 
@@ -219,15 +211,6 @@ def process_extension(extension: dict[str, Any]) -> dict[str, Any] | None:
     # Fetch a human-readable name for the package.
     (pname, _pname_id) = pname_from_url(extension["link"])
 
-    for shell_version in shell_version_map.keys():
-        if pname in package_name_registry[shell_version]:
-            logging.warning(
-                f"Package name '{pname}' for GNOME '{shell_version}' is colliding."
-            )
-            package_name_registry[shell_version][pname].append(uuid)
-        else:
-            package_name_registry[shell_version][pname] = [uuid]
-
     return {
         "uuid": uuid,
         "name": extension["name"],
@@ -342,20 +325,19 @@ def serialize_extensions(processed_extensions: list[dict[str, Any]]) -> None:
 
 
 def find_collisions(
+    extensions: list[dict[str, Any]],
     versions: list[str],
 ) -> dict[PackageName, list[Uuid]]:
-    package_name_registry_for_versions = [
-        package_name_registry
-        for version, package_name_registry in package_name_registry.items()
-        if version in versions
-    ]
-    package_name_registry_merged: dict[PackageName, set[Uuid]] = {}
-    for pkgs in package_name_registry_for_versions:
-        for pname, uuids in pkgs.items():
-            package_name_registry_merged.setdefault(pname, set()).update(uuids)
+    package_name_registry: dict[PackageName, set[Uuid]] = {}
+    for extension in extensions:
+        pname = extension["pname"]
+        uuid = extension["uuid"]
+        for shell_version in versions:
+            if shell_version in extension["shell_version_map"]:
+                package_name_registry.setdefault(pname, set()).add(uuid)
     return {
         pname: list(uuids)
-        for pname, uuids in package_name_registry_merged.items()
+        for pname, uuids in package_name_registry.items()
         if len(uuids) > 1
     }
 
@@ -372,10 +354,9 @@ def main() -> None:
     )
 
     with open(updater_dir_path / "extensions.json", "r") as out:
-        # Check that the generated file actually is valid JSON, just to be sure
-        json.load(out)
+        extensions = json.load(out)
 
-    collisions = find_collisions(versions_to_merge)
+    collisions = find_collisions(extensions, versions_to_merge)
 
     with open(updater_dir_path / "collisions.json", "w") as out:
         json.dump(collisions, out, indent=2, ensure_ascii=False)

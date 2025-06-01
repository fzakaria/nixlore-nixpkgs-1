From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jetbrains.plugins: fix pycharm-community detection (see also parent commit)
Date: Sun, 01 Jun 2025 16:06:23 +0000
Message-ID: <412971.patch.6de8e5726106@nixpkgs.nixlore.dev>
In-Reply-To: <412971@nixpkgs.nixlore.dev>
References: <412971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412971/commits/6de8e57261066b5fa14589d5a9b5e6de3eb2407e
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/update_plugins.py        | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
index 73e3b2a697de..39803933e9bf 100755
--- a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
+++ b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
@@ -171,7 +171,15 @@ def make_plugin_files(plugin_infos: dict, ide_versions: dict, quiet: bool, extra
             "builds": {},
             "name": names[pid]
         }
-        relevant_builds = [builds for ide, builds in ide_versions.items() if ide in plugin_versions["compatible"]] + [extra_builds]
+        relevant_builds = [
+            builds for ide, builds 
+            in ide_versions.items() 
+            if (
+                ide in plugin_versions["compatible"]
+                # TODO: Remove this once we removed pycharm-community
+                or (ide == "pycharm-community" and "pycharm" in plugin_versions["compatible"])
+            )
+        ] + [extra_builds]
         relevant_builds = sorted(list(set(flatten(relevant_builds))))  # Flatten, remove duplicates and sort
         for build in relevant_builds:
             plugin_versions["builds"][build] = get_newest_compatible(pid, build, plugin_infos[pid], quiet)

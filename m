From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains.plugins: extend update script for source builds
Date: Thu, 09 Jan 2025 15:53:44 +0000
Message-ID: <372413.patch.87e5fc4b2044@nixpkgs.nixlore.dev>
In-Reply-To: <372413@nixpkgs.nixlore.dev>
References: <372413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372413/commits/87e5fc4b20449b07ced54aa3a1844d3bcd4713f8
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63e9826972d0912573acd3e35b9d6bd8a36e8804)
---
 .../editors/jetbrains/bin/update_bin.py       |  1 -
 .../jetbrains/plugins/update_plugins.py       | 18 ++++++++---
 pkgs/applications/editors/jetbrains/readme.md | 11 ++++---
 .../editors/jetbrains/source/default.nix      | 32 +++++--------------
 .../editors/jetbrains/source/ides.json        | 22 +++++++++++++
 5 files changed, 50 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/source/ides.json

diff --git a/pkgs/applications/editors/jetbrains/bin/update_bin.py b/pkgs/applications/editors/jetbrains/bin/update_bin.py
index 25616e2321fe..9bea31731589 100755
--- a/pkgs/applications/editors/jetbrains/bin/update_bin.py
+++ b/pkgs/applications/editors/jetbrains/bin/update_bin.py
@@ -149,4 +149,3 @@ subprocess.run(['git', 'commit', f'-m{commitMessage}', '--', f'{versions_file_pa
 logging.info("#### Updating plugins ####")
 plugin_script = current_path.joinpath("../plugins/update_plugins.py").resolve()
 subprocess.call(plugin_script)
-
diff --git a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
index 4b713c7dad92..c2a132cd07b0 100755
--- a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
+++ b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
@@ -21,7 +21,8 @@ TOKENS = {
 }
 SNAPSHOT_VALUE = 99999
 PLUGINS_FILE = Path(__file__).parent.joinpath("plugins.json").resolve()
-IDES_FILE = Path(__file__).parent.joinpath("../bin/versions.json").resolve()
+IDES_BIN_FILE = Path(__file__).parent.joinpath("../bin/versions.json").resolve()
+IDES_SOURCE_FILE = Path(__file__).parent.joinpath("../source/ides.json").resolve()
 # The plugin compatibility system uses a different naming scheme to the ide update system.
 # These dicts convert between them
 FRIENDLY_TO_PLUGIN = {
@@ -313,7 +314,6 @@ def get_plugin_info(pid: str, channel: str) -> dict:
 def ids_to_infos(ids: list[str]) -> dict:
     result = {}
     for pid in ids:
-
         if "-" in pid:
             int_id, channel = pid.split("-", 1)
         else:
@@ -325,17 +325,27 @@ def ids_to_infos(ids: list[str]) -> dict:
 
 
 def get_ide_versions() -> dict:
-    ide_data = load(open(IDES_FILE))
     result = {}
+
+    # Bin IDEs
+    ide_data = load(open(IDES_BIN_FILE))
     for platform in ide_data:
         for product in ide_data[platform]:
-
             version = ide_data[platform][product]["build_number"]
             if product not in result:
                 result[product] = [version]
             elif version not in result[product]:
                 result[product].append(version)
 
+    # Source IDEs
+    ide_source_data = load(open(IDES_SOURCE_FILE))
+    for product, ide_info in ide_source_data.items():
+        version = ide_info["buildNumber"]
+        if product not in result:
+            result[product] = [version]
+        elif version not in result[product]:
+            result[product].append(version)
+
     # Gateway isn't a normal IDE, so it doesn't use the same plugins system
     del result["gateway"]
 
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index b863bcf48288..b060f8161dab 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -15,22 +15,23 @@ To test the build process of every IDE (as well as the process for adding plugin
  - If binaries need patch or some other special treatment, add an entry to `plugins/specialPlugins.nix`
 
 ## How to update stuff:
- - Run ./bin/update_bin.py
- - This will update binary IDEs and plugins, and automatically commit them
+ - Run ./bin/update_bin.py, this will update binary IDEs and plugins, and automatically commit them
  - Source builds need a bit more effort, as they **aren't automated at the moment**:
    - Find the build of the stable release you want to target (usually different for pycharm and idea, should have three components)
    - Build number is avaliable on JetBrains website:
      - IDEA: https://www.jetbrains.com/idea/download/other.html
      - PyCharm: https://www.jetbrains.com/pycharm/download/other.html
-   - Update the `version` & `buildNumber` fields in source/default.nix
+   - Update the `version` & `buildNumber` fields in source/ides.json
    - Empty the `ideaHash`, `androidHash`, `jpsHash` and `restarterHash` (only `ideaHash` and `restarterHash` changes on a regular basis) fields and try to build to get the new hashes
    - Run these commands respectively:
      - `nix build .#jetbrains.idea-community-src.src.src && ./source/build_maven.py source/idea_maven_artefacts.json result/` for IDEA
      - `nix build .#jetbrains.pycharm-community-src.src.src && ./source/build_maven.py source/pycharm_maven_artefacts.json result/` for PyCharm
    - Update `source/brokenPlugins.json` (from https://plugins.jetbrains.com/files/brokenPlugins.json)
    - Do a test build
-   - If it succeeds, make a PR/merge
-   - If it fails, ping/message GenericNerdyUsername
+   - If it succeeds, make a commit
+   - Run ./plugins/update_plugins.py, this will update plugins and automatically commit them
+   - make a PR/merge
+   - If it fails, ping/message GenericNerdyUsername or the nixpkgs Jetbrains maintainer team
 
 ## How to add an IDE:
  - Make dummy entries in `bin/versions.json` (make sure to set the version to something older than the real one)
diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
index 1e277779eed3..a3efd444038d 100644
--- a/pkgs/applications/editors/jetbrains/source/default.nix
+++ b/pkgs/applications/editors/jetbrains/source/default.nix
@@ -1,25 +1,9 @@
-{ callPackage
-}:
-
+let
+  ides = builtins.fromJSON (builtins.readFile ./ides.json);
+in
 {
-  idea-community = callPackage ./build.nix {
-    version = "2024.3.1";
-    buildNumber = "243.22562.145";
-    buildType = "idea";
-    ideaHash = "sha256-So55gxse7TU05F2c1pe/2BPjZ6xNlCi0Lhaxm+45w/M=";
-    androidHash = "sha256-2ZLTh3mwrIWOqn1UHqAVibG5JvfvxinqDna/EGxd0Ds=";
-    jpsHash = "sha256-p3AEHULhVECIicyhCYNkxeQoMAorrbvoIj7jcqxYD2s=";
-    restarterHash = "sha256-m6HK4kxtAlN6EaszI/xpkVYDaY8W3Qn9FGWgvaW/UYI=";
-    mvnDeps = ./idea_maven_artefacts.json;
-  };
-  pycharm-community = callPackage ./build.nix {
-    version = "2024.3";
-    buildNumber = "243.21565.199";
-    buildType = "pycharm";
-    ideaHash = "sha256-NohKF30k3aSYgDUPKrhE2CZmjzT8TK0zw++0Low1OfM=";
-    androidHash = "sha256-H1JegxX6sj7XG0EdZhtzL92GupCCoIq4akgK9t06nXM=";
-    jpsHash = "sha256-p3AEHULhVECIicyhCYNkxeQoMAorrbvoIj7jcqxYD2s=";
-    restarterHash = "sha256-CnTYpYx6SoT6XaS79cm0QpIijIiPKpFh4LfiPJkByXA=";
-    mvnDeps = ./pycharm_maven_artefacts.json;
-  };
-}
+  callPackage,
+}:
+builtins.mapAttrs (
+  _: info: callPackage ./build.nix (info // { mvnDeps = ./. + "/${info.mvnDeps}"; })
+) ides
diff --git a/pkgs/applications/editors/jetbrains/source/ides.json b/pkgs/applications/editors/jetbrains/source/ides.json
new file mode 100644
index 000000000000..fddbfa3ac40c
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/source/ides.json
@@ -0,0 +1,22 @@
+{
+    "idea-community": {
+        "version": "2024.3.1",
+        "buildNumber": "243.22562.145",
+        "buildType": "idea",
+        "ideaHash": "sha256-So55gxse7TU05F2c1pe/2BPjZ6xNlCi0Lhaxm+45w/M=",
+        "androidHash": "sha256-2ZLTh3mwrIWOqn1UHqAVibG5JvfvxinqDna/EGxd0Ds=",
+        "jpsHash": "sha256-p3AEHULhVECIicyhCYNkxeQoMAorrbvoIj7jcqxYD2s=",
+        "restarterHash": "sha256-m6HK4kxtAlN6EaszI/xpkVYDaY8W3Qn9FGWgvaW/UYI=",
+        "mvnDeps": "idea_maven_artefacts.json"
+    },
+    "pycharm-community": {
+        "version": "2024.3",
+        "buildNumber": "243.21565.199",
+        "buildType": "pycharm",
+        "ideaHash": "sha256-NohKF30k3aSYgDUPKrhE2CZmjzT8TK0zw++0Low1OfM=",
+        "androidHash": "sha256-H1JegxX6sj7XG0EdZhtzL92GupCCoIq4akgK9t06nXM=",
+        "jpsHash": "sha256-p3AEHULhVECIicyhCYNkxeQoMAorrbvoIj7jcqxYD2s=",
+        "restarterHash": "sha256-CnTYpYx6SoT6XaS79cm0QpIijIiPKpFh4LfiPJkByXA=",
+        "mvnDeps": "pycharm_maven_artefacts.json"
+    }
+}
\ No newline at end of file

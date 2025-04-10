From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions-update: rename
Date: Thu, 10 Apr 2025 04:30:03 +0000
Message-ID: <397581.patch.3c3d212a24b2@nixpkgs.nixlore.dev>
In-Reply-To: <397581@nixpkgs.nixlore.dev>
References: <397581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397581/commits/3c3d212a24b2123ba78dd1b83590b27987844b6d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/charliermarsh.ruff/default.nix |   4 +-
 .../vscode/extensions/language-packs.nix      |   4 +-
 .../extensions/ms-python.python/default.nix   |   4 +-
 .../rooveterinaryinc.roo-cline/default.nix    |   4 +-
 .../extensions/visualjj.visualjj/default.nix  |   4 +-
 .../vs/vscode-extension-update/package.nix    |   5 +
 .../vscode-extension-update-script.nix        |  13 +
 .../vscode_extension_batch_update.py          | 117 +++++
 .../vscode_extension_update.py                | 440 ++++++++++++++++++
 .../vs/vscode-extensions-update/package.nix   |   5 -
 .../vscode-extensions-update-script.nix       |  13 -
 .../vscode_extensions_batch_update.py         | 117 -----
 .../vscode_extensions_update.py               | 440 ------------------
 pkgs/top-level/all-packages.nix               |   4 +-
 14 files changed, 587 insertions(+), 587 deletions(-)
 create mode 100644 pkgs/by-name/vs/vscode-extension-update/package.nix
 create mode 100644 pkgs/by-name/vs/vscode-extension-update/vscode-extension-update-script.nix
 create mode 100755 pkgs/by-name/vs/vscode-extension-update/vscode_extension_batch_update.py
 create mode 100755 pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
 delete mode 100644 pkgs/by-name/vs/vscode-extensions-update/package.nix
 delete mode 100644 pkgs/by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix
 delete mode 100755 pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_batch_update.py
 delete mode 100755 pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py

diff --git a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
index 4653457b99bb..6de5a22caf04 100644
--- a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
@@ -3,7 +3,7 @@
   lib,
   vscode-utils,
   ruff,
-  vscode-extensions-update-script,
+  vscode-extension-update-script,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -45,7 +45,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     ln -sf ${lib.getExe ruff} "$out/$installPrefix/bundled/libs/bin/ruff"
   '';
 
-  passthru.updateScript = vscode-extensions-update-script { extraArgs = [ "--platforms" ]; };
+  passthru.updateScript = vscode-extension-update-script { extraArgs = [ "--platforms" ]; };
 
   meta = {
     license = lib.licenses.mit;
diff --git a/pkgs/applications/editors/vscode/extensions/language-packs.nix b/pkgs/applications/editors/vscode/extensions/language-packs.nix
index 627e009c9a54..ccfc61b9e17f 100644
--- a/pkgs/applications/editors/vscode/extensions/language-packs.nix
+++ b/pkgs/applications/editors/vscode/extensions/language-packs.nix
@@ -3,7 +3,7 @@
   vscode-utils,
   writeShellScript,
   nix-update,
-  vscode-extensions-update,
+  vscode-extension-update,
 }:
 
 with vscode-utils;
@@ -24,7 +24,7 @@ let
       };
       passthru.updateScript = lib.optionalAttrs (language == "fr") (
         writeShellScript "vscode-language-packs-update-script" ''
-          ${lib.getExe vscode-extensions-update} vscode-extensions.ms-ceintl.vscode-language-pack-fr --override-filename "pkgs/applications/editors/vscode/extensions/language-packs.nix"
+          ${lib.getExe vscode-extension-update} vscode-extensions.ms-ceintl.vscode-language-pack-fr --override-filename "pkgs/applications/editors/vscode/extensions/language-packs.nix"
           for lang in cs de es it ja ko pl pt-br qps-ploc ru tr zh-hans zh-hant; do
             ${lib.getExe nix-update} --version "skip" "vscode-extensions.ms-ceintl.vscode-language-pack-$lang" --override-filename "pkgs/applications/editors/vscode/extensions/language-packs.nix"
           done
diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
index 329a96835187..feb136b5acad 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
@@ -8,7 +8,7 @@
   # Defaults to `false` as we expect it to be project specific most of the time.
   pythonUseFixed ? false,
   # For updateScript
-  vscode-extensions-update-script,
+  vscode-extension-update-script,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension rec {
@@ -45,7 +45,7 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
         --replace-fail "\"default\":\"python\"" "\"default\":\"${python3.interpreter}\""
     '';
 
-  passthru.updateScript = vscode-extensions-update-script { };
+  passthru.updateScript = vscode-extension-update-script { };
 
   meta = {
     description = "Visual Studio Code extension with rich support for the Python language";
diff --git a/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix b/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix
index e4562b1713e7..b8725ddef966 100644
--- a/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   vscode-utils,
-  vscode-extensions-update-script,
+  vscode-extension-update-script,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -12,7 +12,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-+Bi9nHRXXZGKGvTS8o0CbtS6KBJmQz+Wiiinqs16vZA=";
   };
 
-  passthru.updateScript = vscode-extensions-update-script { };
+  passthru.updateScript = vscode-extension-update-script { };
 
   meta = {
     description = "AI-powered autonomous coding agent that lives in your editor";
diff --git a/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix b/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
index 5bbccd2b23e3..6508522d930e 100644
--- a/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   vscode-utils,
-  vscode-extensions-update-script,
+  vscode-extension-update-script,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -35,7 +35,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
 
-  passthru.updateScript = vscode-extensions-update-script { extraArgs = [ "--platforms" ]; };
+  passthru.updateScript = vscode-extension-update-script { extraArgs = [ "--platforms" ]; };
 
   meta = {
     description = "Jujutsu version control integration, for simpler Git workflow";
diff --git a/pkgs/by-name/vs/vscode-extension-update/package.nix b/pkgs/by-name/vs/vscode-extension-update/package.nix
new file mode 100644
index 000000000000..b0d73e775bc1
--- /dev/null
+++ b/pkgs/by-name/vs/vscode-extension-update/package.nix
@@ -0,0 +1,5 @@
+{
+  writeScriptBin,
+}:
+
+writeScriptBin "vscode-extension-update" (builtins.readFile ./vscode_extension_update.py)
diff --git a/pkgs/by-name/vs/vscode-extension-update/vscode-extension-update-script.nix b/pkgs/by-name/vs/vscode-extension-update/vscode-extension-update-script.nix
new file mode 100644
index 000000000000..5fcf904653c9
--- /dev/null
+++ b/pkgs/by-name/vs/vscode-extension-update/vscode-extension-update-script.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  vscode-extension-update,
+}:
+
+{
+  attrPath ? null,
+  extraArgs ? [ ],
+}:
+
+[ "${lib.getExe vscode-extension-update}" ]
+++ lib.optionals (attrPath != null) [ attrPath ]
+++ extraArgs
diff --git a/pkgs/by-name/vs/vscode-extension-update/vscode_extension_batch_update.py b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_batch_update.py
new file mode 100755
index 000000000000..069a468c4f82
--- /dev/null
+++ b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_batch_update.py
@@ -0,0 +1,117 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p nix python3 python3Packages.loguru nix-search-tv vscode-extension-update gitMinimal
+
+import argparse
+import subprocess
+
+from loguru import logger
+
+
+class VSCodeExtensionBatchUpdater:
+    # Extensions to be skipped
+    _excluded_extensions = [
+        # wrong upstream constraint: 0.10.x
+        "vscode-extensions.ms-vscode.theme-tomorrowkit",
+        "vscode-extensions.richie5um2.snake-trail",
+        # not supported
+        "vscode-extensions.ms-ceintl.vscode-language-pack-cs",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-de",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-es",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-fr",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-it",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-ja",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-ko",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-pt-br",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-qps-ploc",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-ru",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-tr",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-zh-hans",
+        "vscode-extensions.ms-ceintl.vscode-language-pack-zh-hant",
+    ]
+
+    # Unable to determine the correct file location
+    _extension_file_map = {
+        "vscode-extensions.hashicorp.terraform": "pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix",
+        "vscode-extensions.betterthantomorrow.calva": "pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix",
+    }
+
+    def __init__(self):
+        self.parser = argparse.ArgumentParser(
+            description="Batch update VSCode extensions"
+        )
+        # By default, update command skips extensions with updateScript or need '--platforms'
+        self.parser.add_argument(
+            "--platforms",
+            action="store_true",
+            help="add '--platforms' to update command from some extensions",
+        )
+        self.platforms = self.parser.parse_args().platforms
+
+    def execute_command(
+        self, command, env: dict[str, str] = None, shell: bool = False
+    ) -> str:
+        logger.debug("Executing command: {} (shell={})", command, shell)
+        return subprocess.run(
+            command,
+            check=True,
+            capture_output=True,
+            text=True,
+            env=env,
+            shell=shell,
+        ).stdout.strip()
+
+    def _get_extension_list(self) -> list[str]:
+        # Get extension list from nix-search-tv output
+        command = "nix-search-tv print | grep '^nixpkgs/ vscode-extensions\\.' | cut -d' ' -f2-"
+        output = self.execute_command(command, shell=True)
+        extension_list = output.splitlines()
+        logger.info("Found {} extensions: {}", len(extension_list), extension_list)
+        return extension_list
+
+    def _has_update_script(self, extension: str) -> bool:
+        try:
+            result = self._get_nix_attribute(f"{extension}.updateScript")
+            return "not found" not in result
+        except subprocess.CalledProcessError:
+            return False
+
+    def _has_platform_source(self, extension: str) -> bool:
+        source_url = self._get_nix_attribute(f"{extension}.src.url")
+        return "targetPlatform=" in source_url
+
+    def _get_nix_attribute(self, attribute: str) -> str:
+        return self.execute_command(["nix", "eval", "--raw", "-f", ".", attribute])
+
+    def _get_extension_filename(self, extension: str) -> str | None:
+        return self._extension_file_map.get(extension)
+
+    def _update_extension(self, extension: str) -> None:
+        logger.info("Updating extension: {}", extension)
+        if extension in self._excluded_extensions:
+            return
+        try:
+            if self._has_update_script(extension):
+                return
+            update_command = ["vscode-extension-update", extension, "--commit"]
+            if self._has_platform_source(extension):
+                if self.platforms:
+                    update_command.append("--platforms")
+                else:
+                    return
+            filename = self._get_extension_filename(extension)
+            if filename:
+                update_command.extend(["--override-filename", filename])
+            self.execute_command(update_command)
+            logger.info("Updated extension: {}", extension)
+        except subprocess.CalledProcessError:
+            logger.error("Failed to update extension: {}", extension)
+            self.execute_command(["git", "restore", "."])
+
+    def run(self) -> None:
+        for extension in self._get_extension_list():
+            self._update_extension(extension)
+
+
+if __name__ == "__main__":
+    updater = VSCodeExtensionBatchUpdater()
+    updater.run()
diff --git a/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
new file mode 100755
index 000000000000..a8d8cbf17e2c
--- /dev/null
+++ b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
@@ -0,0 +1,440 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p nix python3 python3Packages.loguru nodePackages.semver vsce nix-update gitMinimal coreutils common-updater-scripts
+
+import argparse
+import json
+import os
+import re
+import subprocess
+import sys
+
+from loguru import logger
+
+
+class VSCodeExtensionUpdater:
+    """
+    A class to update VSCode extension version.
+    """
+
+    def __init__(self):
+        self.parser = argparse.ArgumentParser(
+            description="Update VSCode extension version."
+        )
+        self.parser.add_argument(
+            "attribute",
+            nargs="?",
+            default=os.getenv("UPDATE_NIX_ATTR_PATH"),
+            help="nix attribute path of the extension",
+        )
+        self.parser.add_argument(
+            "--override-filename", help="override-filename for nix-update"
+        )
+        self.parser.add_argument(
+            "--pre-release",
+            action="store_true",
+            help="allow check pre-release versions",
+        )
+        self.parser.add_argument(
+            "--platforms",
+            action="store_true",
+            help="set system according to meta.platforms for nix-update",
+        )
+        self.parser.add_argument(
+            "--commit", action="store_true", help="commit the updated package"
+        )
+        self.args = self.parser.parse_args()
+        self.attribute_path = self.args.attribute
+        if not self.attribute_path:
+            logger.error("Error: Attribute path is required.")
+            sys.exit(1)
+        self.target_vscode_version = self._get_nix_vscode_version()
+        self.current_version = self._get_nix_vscode_extension_version()
+        self.override_filename = self.args.override_filename
+        self.allow_pre_release = self.args.pre_release
+        self.commit = self.args.commit
+        self.extension_publisher = self._get_nix_vscode_extension_publisher()
+        self.extension_name = self._get_nix_vscode_extension_name()
+        self.extension_marketplace_id = (
+            f"{self.extension_publisher}.{self.extension_name}"
+        )
+        self.nix_system = self.get_nix_system()
+        self.nix_systems = self._get_nix_vscode_extension_platforms() or [
+            self.nix_system
+        ]
+        if not self.args.platforms:
+            self.nix_systems = (
+                [self.nix_system]
+                if self.nix_system in self.nix_systems
+                else self.nix_systems[:1]
+            )
+        if self.nix_system in self.nix_systems:
+            self.nix_systems.remove(self.nix_system)
+            self.nix_systems.insert(0, self.nix_system)
+        self.supported_nix_systems = self.get_supported_nix_systems()
+        logger.info(f"VSCode version: {self.target_vscode_version}")
+        logger.info(f"Extension Marketplace ID: {self.extension_marketplace_id}")
+        logger.info(f"Extension Current Version: {self.current_version}")
+
+    def execute_command(
+        self, commandline: list[str], env: dict[str, str] = None
+    ) -> str:
+        """
+        Executes a shell command and returns its output.
+        """
+        logger.debug("Executing command: {}", commandline)
+        return subprocess.run(
+            commandline,
+            check=True,
+            capture_output=True,
+            text=True,
+            env=env,
+        ).stdout.strip()
+
+    def _get_nix_attribute(self, attribute_path: str) -> str:
+        """
+        Retrieves a raw Nix attribute value.
+        """
+        return self.execute_command(["nix", "eval", "--raw", "-f", ".", attribute_path])
+
+    def get_nix_system(self) -> str:
+        """
+        Retrieves system from Nix.
+        """
+        return self._get_nix_attribute("system")
+
+    def get_supported_nix_systems(self) -> list[str]:
+        nix_config = self.execute_command(["nix", "config", "show"])
+        system = None
+        extra_platforms = []
+        for line in nix_config.splitlines():
+            if "=" not in line:
+                continue
+            key, value = line.split("=", 1)
+            key = key.strip()
+            value = value.strip()
+            if key == "system":
+                system = value
+            elif key == "extra-platforms":
+                extra_platforms = value.strip("[]").replace('"', "").split()
+        return ([system] if system is not None else []) + extra_platforms
+
+    def _get_nix_vscode_extension_src_hash(self, system: str) -> str:
+        url = self.execute_command(
+            [
+                "nix",
+                "eval",
+                "--raw",
+                "-f",
+                ".",
+                f"{self.attribute_path}.src.url",
+                "--system",
+                system,
+            ]
+        )
+        if "warning" not in url:
+            sha256 = self.execute_command(["nix-prefetch-url", url])
+            hash = self.execute_command(
+                [
+                    "nix",
+                    "hash",
+                    "convert",
+                    "--to",
+                    "sri",
+                    "--hash-algo",
+                    "sha256",
+                    sha256,
+                ]
+            )
+            return hash
+
+    def get_target_platform(self, nix_system: str) -> str:
+        """
+        Retrieves the VS Code targetPlatform variable based on the Nix system.
+        """
+        platform_mapping = {
+            "x86_64-linux": "linux-x64",
+            "aarch64-linux": "linux-arm64",
+            "armv7l-linux": "linux-armhf",
+            "x86_64-darwin": "darwin-x64",
+            "aarch64-darwin": "darwin-arm64",
+            "x86_64-windows": "win32-x64",
+            "aarch64-windows": "win32-arm64",
+        }
+        try:
+            return platform_mapping[nix_system]
+        except KeyError:
+            logger.error(
+                f"Error: Unknown Nix system '{nix_system}'. Cannot determine targetPlatform."
+            )
+            sys.exit(1)
+
+    def _get_nix_vscode_version(self) -> str:
+        """
+        Retrieves the current VSCode version from Nix.
+        """
+        return self._get_nix_attribute("vscode.version")
+
+    def _get_nix_vscode_extension_version(self) -> str:
+        """
+        Retrieves the extension current version from Nix.
+        """
+        return os.getenv("UPDATE_NIX_OLD_VERSION") or self._get_nix_attribute(
+            f"{self.attribute_path}.version"
+        )
+
+    def _get_nix_vscode_extension_platforms(self) -> list[str]:
+        """
+        Retrieves the extension meta.platforms from Nix.
+        """
+        try:
+            return json.loads(
+                self.execute_command(
+                    [
+                        "nix",
+                        "eval",
+                        "--json",
+                        "-f",
+                        ".",
+                        f"{self.attribute_path}.meta.platforms",
+                    ]
+                )
+            )
+        except subprocess.CalledProcessError:
+            return []
+
+    def _get_nix_vscode_extension_publisher(self) -> str:
+        """
+        Retrieves the extension publisher from Nix.
+        """
+        return self._get_nix_attribute(f"{self.attribute_path}.vscodeExtPublisher")
+
+    def _get_nix_vscode_extension_name(self) -> str:
+        """
+        Retrieves the extension name from Nix.
+        """
+        return self._get_nix_attribute(f"{self.attribute_path}.vscodeExtName")
+
+    def get_marketplace_extension_data(self, extension_id: str) -> dict:
+        """
+        Retrieves extension data from the VSCode Marketplace using vsce.
+        """
+        command = ["vsce", "show", extension_id, "--json"]
+        try:
+            output = self.execute_command(command)
+            return json.loads(output)
+        except (json.JSONDecodeError, subprocess.CalledProcessError) as e:
+            logger.exception(e)
+            sys.exit(1)
+
+    def find_compatible_extension_version(
+        self, extension_versions: list, target_platform: str
+    ) -> str:
+        """
+        Finds the first compatible extension version based on Target Platform and VSCode compatibility.
+        """
+        for version_info in extension_versions:
+            candidate_platform = version_info.get("targetPlatform", None)
+            if candidate_platform is not None and candidate_platform != target_platform:
+                continue
+            candidate_version = version_info.get("version")
+            candidate_pre_release = next(
+                (
+                    prop.get("value")
+                    for prop in version_info.get("properties", [])
+                    if prop.get("key") == "Microsoft.VisualStudio.Code.PreRelease"
+                ),
+                None,
+            )
+            if candidate_pre_release and not self.allow_pre_release:
+                logger.debug(f"Skipping PreRelease version {candidate_version}")
+                continue
+            engine_version_constraint = next(
+                (
+                    prop.get("value")
+                    for prop in version_info.get("properties", [])
+                    if prop.get("key") == "Microsoft.VisualStudio.Code.Engine"
+                ),
+                None,
+            )
+            if engine_version_constraint:
+                logger.debug(
+                    f"Testing extension version: {candidate_version} with VSCode {self.target_vscode_version} (constraint: {engine_version_constraint})"
+                )
+                engine_version_constraint = self.replace_version_symbol(
+                    engine_version_constraint
+                )
+                try:
+                    self.execute_command(
+                        [
+                            "semver",
+                            self.target_vscode_version,
+                            "-r",
+                            engine_version_constraint,
+                        ]
+                    )
+                    logger.info(f"Compatible version found: {candidate_version}")
+                    return candidate_version
+                except (ValueError, subprocess.CalledProcessError):
+                    logger.debug(
+                        f"Version {candidate_version} is not compatible with VSCode {self.target_vscode_version} (constraint: {engine_version_constraint})."
+                    )
+                continue
+            return candidate_version
+        else:
+            logger.error("Error: not found compatible version.")
+            sys.exit(1)
+
+    def replace_version_symbol(self, version: str) -> str:
+        version = re.sub(r"^\^", ">=", version)
+        return version
+
+    def update_version_for_default_nix(self, content: str, new_version: str):
+        target_name = self.attribute_path.removeprefix("vscode-extensions.")
+        pattern = re.compile(
+            rf"{re.escape(target_name)}\s*=\s*buildVscodeMarketplaceExtension\s*\{{",
+            re.MULTILINE,
+        )
+        match = pattern.search(content)
+        if not match:
+            raise ValueError("Target block not found.")
+        brace_start = content.find("{", match.end() - 1)
+        if brace_start == -1:
+            raise ValueError("Opening brace not found.")
+        count = 0
+        pos = brace_start
+        text_len = len(content)
+        while pos < text_len:
+            if content[pos] == "{":
+                count += 1
+            elif content[pos] == "}":
+                count -= 1
+                if count == 0:
+                    break
+            pos += 1
+        if count != 0:
+            raise ValueError("Braces mismatch.")
+        block_end = pos
+        block_text = content[brace_start : block_end + 1]
+        version_pattern = re.compile(r'(version\s*=\s*")([^"]+)(";)')
+
+        def repl(m):
+            match_version = m.group(2)
+            if self.current_version == match_version:
+                return f"{m.group(1)}{new_version}{m.group(3)}"
+            return m.group(0)
+
+        new_block_text, count_sub = version_pattern.subn(repl, block_text)
+        if count_sub == 0:
+            raise ValueError("No version field updated.")
+        updated_content = (
+            content[:brace_start] + new_block_text + content[block_end + 1 :]
+        )
+        with open(
+            self.override_filename,
+            "w",
+            encoding="utf-8",
+        ) as f:
+            f.write(updated_content)
+
+    def run_nix_update(self, new_version: str, system: str) -> None:
+        """
+        Builds and executes the nix-update command.
+        """
+        if not self.override_filename:
+            self.override_filename = self.execute_command(
+                [
+                    "nix",
+                    "edit",
+                    "--extra-experimental-features",
+                    "nix-command",
+                    "-f",
+                    ".",
+                    self.attribute_path,
+                ],
+                env={**os.environ, "EDITOR": "echo"},
+            )
+            if (
+                "pkgs/applications/editors/vscode/extensions/vscode-utils.nix"
+                in self.override_filename
+            ) and os.path.exists(
+                "pkgs/applications/editors/vscode/extensions/default.nix"
+            ):
+                self.override_filename = (
+                    "pkgs/applications/editors/vscode/extensions/default.nix"
+                )
+        if (
+            new_version != "skip"
+            and "pkgs/applications/editors/vscode/extensions/default.nix"
+            in self.override_filename
+        ):
+            with logger.catch(exception=(IOError, ValueError)):
+                with open(
+                    self.override_filename,
+                    "r",
+                    encoding="utf-8",
+                ) as f:
+                    content = f.read()
+                if content.count(self.current_version) > 1:
+                    self.update_version_for_default_nix(content, new_version)
+                    new_version = "skip"
+        if system not in self.supported_nix_systems:
+            hash = self._get_nix_vscode_extension_src_hash(system)
+            update_command = [
+                "update-source-version",
+                self.attribute_path,
+                self.new_version,
+                hash,
+                f"--system={system}",
+                "--ignore-same-version",
+                "--ignore-same-hash",
+                f"--file={self.override_filename}",
+            ]
+        else:
+            update_command = [
+                "nix-update",
+                self.attribute_path,
+                "--version",
+                new_version,
+                "--override-filename",
+                self.override_filename,
+                "--system",
+                system,
+            ]
+        self.execute_command(update_command)
+
+    def run(self):
+        marketplace_data = self.get_marketplace_extension_data(
+            self.extension_marketplace_id
+        )
+        available_versions = marketplace_data.get("versions", [])
+        logger.info(
+            f"Total versions found for {self.extension_marketplace_id}: {len(available_versions)}"
+        )
+        self.new_version = self.find_compatible_extension_version(
+            available_versions, self.get_target_platform(self.nix_systems[0])
+        )
+        try:
+            self.execute_command(
+                ["semver", self.current_version, "-r", f"<{self.new_version}"]
+            )
+        except subprocess.CalledProcessError:
+            logger.info("Already up to date or new version is older!")
+            sys.exit(0)
+        for i, system in enumerate(self.nix_systems):
+            version = self.new_version if i == 0 else "skip"
+            self.run_nix_update(version, system)
+        if self.commit:
+            self.execute_command(["git", "add", self.override_filename])
+            self.execute_command(
+                [
+                    "git",
+                    "commit",
+                    "-m",
+                    f"{self.attribute_path}: {self.current_version} -> {self.new_version}",
+                ]
+            )
+
+
+if __name__ == "__main__":
+    updater = VSCodeExtensionUpdater()
+    updater.run()
diff --git a/pkgs/by-name/vs/vscode-extensions-update/package.nix b/pkgs/by-name/vs/vscode-extensions-update/package.nix
deleted file mode 100644
index 80c333ddf23d..000000000000
--- a/pkgs/by-name/vs/vscode-extensions-update/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  writeScriptBin,
-}:
-
-writeScriptBin "vscode-extensions-update" (builtins.readFile ./vscode_extensions_update.py)
diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix b/pkgs/by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix
deleted file mode 100644
index af432feb58e4..000000000000
--- a/pkgs/by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{
-  lib,
-  vscode-extensions-update,
-}:
-
-{
-  attrPath ? null,
-  extraArgs ? [ ],
-}:
-
-[ "${lib.getExe vscode-extensions-update}" ]
-++ lib.optionals (attrPath != null) [ attrPath ]
-++ extraArgs
diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_batch_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_batch_update.py
deleted file mode 100755
index 057065ace59f..000000000000
--- a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_batch_update.py
+++ /dev/null
@@ -1,117 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p nix python3 python3Packages.loguru nix-search-tv vscode-extensions-update gitMinimal
-
-import argparse
-import subprocess
-
-from loguru import logger
-
-
-class VSCodeExtensionBatchUpdater:
-    # Extensions to be skipped
-    _excluded_extensions = [
-        # wrong upstream constraint: 0.10.x
-        "vscode-extensions.ms-vscode.theme-tomorrowkit",
-        "vscode-extensions.richie5um2.snake-trail",
-        # not supported
-        "vscode-extensions.ms-ceintl.vscode-language-pack-cs",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-de",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-es",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-fr",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-it",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-ja",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-ko",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-pt-br",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-qps-ploc",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-ru",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-tr",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-zh-hans",
-        "vscode-extensions.ms-ceintl.vscode-language-pack-zh-hant",
-    ]
-
-    # Unable to determine the correct file location
-    _extension_file_map = {
-        "vscode-extensions.hashicorp.terraform": "pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix",
-        "vscode-extensions.betterthantomorrow.calva": "pkgs/applications/editors/vscode/extensions/betterthantomorrow.calva/default.nix",
-    }
-
-    def __init__(self):
-        self.parser = argparse.ArgumentParser(
-            description="Batch update VSCode extensions"
-        )
-        # By default, update command skips extensions with updateScript or need '--platforms'
-        self.parser.add_argument(
-            "--platforms",
-            action="store_true",
-            help="add '--platforms' to update command from some extensions",
-        )
-        self.platforms = self.parser.parse_args().platforms
-
-    def execute_command(
-        self, command, env: dict[str, str] = None, shell: bool = False
-    ) -> str:
-        logger.debug("Executing command: {} (shell={})", command, shell)
-        return subprocess.run(
-            command,
-            check=True,
-            capture_output=True,
-            text=True,
-            env=env,
-            shell=shell,
-        ).stdout.strip()
-
-    def _get_extension_list(self) -> list[str]:
-        # Get extension list from nix-search-tv output
-        command = "nix-search-tv print | grep '^nixpkgs/ vscode-extensions\\.' | cut -d' ' -f2-"
-        output = self.execute_command(command, shell=True)
-        extension_list = output.splitlines()
-        logger.info("Found {} extensions: {}", len(extension_list), extension_list)
-        return extension_list
-
-    def _has_update_script(self, extension: str) -> bool:
-        try:
-            result = self._get_nix_attribute(f"{extension}.updateScript")
-            return "not found" not in result
-        except subprocess.CalledProcessError:
-            return False
-
-    def _has_platform_source(self, extension: str) -> bool:
-        source_url = self._get_nix_attribute(f"{extension}.src.url")
-        return "targetPlatform=" in source_url
-
-    def _get_nix_attribute(self, attribute: str) -> str:
-        return self.execute_command(["nix", "eval", "--raw", "-f", ".", attribute])
-
-    def _get_extension_filename(self, extension: str) -> str | None:
-        return self._extension_file_map.get(extension)
-
-    def _update_extension(self, extension: str) -> None:
-        logger.info("Updating extension: {}", extension)
-        if extension in self._excluded_extensions:
-            return
-        try:
-            if self._has_update_script(extension):
-                return
-            update_command = ["vscode-extensions-update", extension, "--commit"]
-            if self._has_platform_source(extension):
-                if self.platforms:
-                    update_command.append("--platforms")
-                else:
-                    return
-            filename = self._get_extension_filename(extension)
-            if filename:
-                update_command.extend(["--override-filename", filename])
-            self.execute_command(update_command)
-            logger.info("Updated extension: {}", extension)
-        except subprocess.CalledProcessError:
-            logger.error("Failed to update extension: {}", extension)
-            self.execute_command(["git", "restore", "."])
-
-    def run(self) -> None:
-        for extension in self._get_extension_list():
-            self._update_extension(extension)
-
-
-if __name__ == "__main__":
-    updater = VSCodeExtensionBatchUpdater()
-    updater.run()
diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
deleted file mode 100755
index a8d8cbf17e2c..000000000000
--- a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
+++ /dev/null
@@ -1,440 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p nix python3 python3Packages.loguru nodePackages.semver vsce nix-update gitMinimal coreutils common-updater-scripts
-
-import argparse
-import json
-import os
-import re
-import subprocess
-import sys
-
-from loguru import logger
-
-
-class VSCodeExtensionUpdater:
-    """
-    A class to update VSCode extension version.
-    """
-
-    def __init__(self):
-        self.parser = argparse.ArgumentParser(
-            description="Update VSCode extension version."
-        )
-        self.parser.add_argument(
-            "attribute",
-            nargs="?",
-            default=os.getenv("UPDATE_NIX_ATTR_PATH"),
-            help="nix attribute path of the extension",
-        )
-        self.parser.add_argument(
-            "--override-filename", help="override-filename for nix-update"
-        )
-        self.parser.add_argument(
-            "--pre-release",
-            action="store_true",
-            help="allow check pre-release versions",
-        )
-        self.parser.add_argument(
-            "--platforms",
-            action="store_true",
-            help="set system according to meta.platforms for nix-update",
-        )
-        self.parser.add_argument(
-            "--commit", action="store_true", help="commit the updated package"
-        )
-        self.args = self.parser.parse_args()
-        self.attribute_path = self.args.attribute
-        if not self.attribute_path:
-            logger.error("Error: Attribute path is required.")
-            sys.exit(1)
-        self.target_vscode_version = self._get_nix_vscode_version()
-        self.current_version = self._get_nix_vscode_extension_version()
-        self.override_filename = self.args.override_filename
-        self.allow_pre_release = self.args.pre_release
-        self.commit = self.args.commit
-        self.extension_publisher = self._get_nix_vscode_extension_publisher()
-        self.extension_name = self._get_nix_vscode_extension_name()
-        self.extension_marketplace_id = (
-            f"{self.extension_publisher}.{self.extension_name}"
-        )
-        self.nix_system = self.get_nix_system()
-        self.nix_systems = self._get_nix_vscode_extension_platforms() or [
-            self.nix_system
-        ]
-        if not self.args.platforms:
-            self.nix_systems = (
-                [self.nix_system]
-                if self.nix_system in self.nix_systems
-                else self.nix_systems[:1]
-            )
-        if self.nix_system in self.nix_systems:
-            self.nix_systems.remove(self.nix_system)
-            self.nix_systems.insert(0, self.nix_system)
-        self.supported_nix_systems = self.get_supported_nix_systems()
-        logger.info(f"VSCode version: {self.target_vscode_version}")
-        logger.info(f"Extension Marketplace ID: {self.extension_marketplace_id}")
-        logger.info(f"Extension Current Version: {self.current_version}")
-
-    def execute_command(
-        self, commandline: list[str], env: dict[str, str] = None
-    ) -> str:
-        """
-        Executes a shell command and returns its output.
-        """
-        logger.debug("Executing command: {}", commandline)
-        return subprocess.run(
-            commandline,
-            check=True,
-            capture_output=True,
-            text=True,
-            env=env,
-        ).stdout.strip()
-
-    def _get_nix_attribute(self, attribute_path: str) -> str:
-        """
-        Retrieves a raw Nix attribute value.
-        """
-        return self.execute_command(["nix", "eval", "--raw", "-f", ".", attribute_path])
-
-    def get_nix_system(self) -> str:
-        """
-        Retrieves system from Nix.
-        """
-        return self._get_nix_attribute("system")
-
-    def get_supported_nix_systems(self) -> list[str]:
-        nix_config = self.execute_command(["nix", "config", "show"])
-        system = None
-        extra_platforms = []
-        for line in nix_config.splitlines():
-            if "=" not in line:
-                continue
-            key, value = line.split("=", 1)
-            key = key.strip()
-            value = value.strip()
-            if key == "system":
-                system = value
-            elif key == "extra-platforms":
-                extra_platforms = value.strip("[]").replace('"', "").split()
-        return ([system] if system is not None else []) + extra_platforms
-
-    def _get_nix_vscode_extension_src_hash(self, system: str) -> str:
-        url = self.execute_command(
-            [
-                "nix",
-                "eval",
-                "--raw",
-                "-f",
-                ".",
-                f"{self.attribute_path}.src.url",
-                "--system",
-                system,
-            ]
-        )
-        if "warning" not in url:
-            sha256 = self.execute_command(["nix-prefetch-url", url])
-            hash = self.execute_command(
-                [
-                    "nix",
-                    "hash",
-                    "convert",
-                    "--to",
-                    "sri",
-                    "--hash-algo",
-                    "sha256",
-                    sha256,
-                ]
-            )
-            return hash
-
-    def get_target_platform(self, nix_system: str) -> str:
-        """
-        Retrieves the VS Code targetPlatform variable based on the Nix system.
-        """
-        platform_mapping = {
-            "x86_64-linux": "linux-x64",
-            "aarch64-linux": "linux-arm64",
-            "armv7l-linux": "linux-armhf",
-            "x86_64-darwin": "darwin-x64",
-            "aarch64-darwin": "darwin-arm64",
-            "x86_64-windows": "win32-x64",
-            "aarch64-windows": "win32-arm64",
-        }
-        try:
-            return platform_mapping[nix_system]
-        except KeyError:
-            logger.error(
-                f"Error: Unknown Nix system '{nix_system}'. Cannot determine targetPlatform."
-            )
-            sys.exit(1)
-
-    def _get_nix_vscode_version(self) -> str:
-        """
-        Retrieves the current VSCode version from Nix.
-        """
-        return self._get_nix_attribute("vscode.version")
-
-    def _get_nix_vscode_extension_version(self) -> str:
-        """
-        Retrieves the extension current version from Nix.
-        """
-        return os.getenv("UPDATE_NIX_OLD_VERSION") or self._get_nix_attribute(
-            f"{self.attribute_path}.version"
-        )
-
-    def _get_nix_vscode_extension_platforms(self) -> list[str]:
-        """
-        Retrieves the extension meta.platforms from Nix.
-        """
-        try:
-            return json.loads(
-                self.execute_command(
-                    [
-                        "nix",
-                        "eval",
-                        "--json",
-                        "-f",
-                        ".",
-                        f"{self.attribute_path}.meta.platforms",
-                    ]
-                )
-            )
-        except subprocess.CalledProcessError:
-            return []
-
-    def _get_nix_vscode_extension_publisher(self) -> str:
-        """
-        Retrieves the extension publisher from Nix.
-        """
-        return self._get_nix_attribute(f"{self.attribute_path}.vscodeExtPublisher")
-
-    def _get_nix_vscode_extension_name(self) -> str:
-        """
-        Retrieves the extension name from Nix.
-        """
-        return self._get_nix_attribute(f"{self.attribute_path}.vscodeExtName")
-
-    def get_marketplace_extension_data(self, extension_id: str) -> dict:
-        """
-        Retrieves extension data from the VSCode Marketplace using vsce.
-        """
-        command = ["vsce", "show", extension_id, "--json"]
-        try:
-            output = self.execute_command(command)
-            return json.loads(output)
-        except (json.JSONDecodeError, subprocess.CalledProcessError) as e:
-            logger.exception(e)
-            sys.exit(1)
-
-    def find_compatible_extension_version(
-        self, extension_versions: list, target_platform: str
-    ) -> str:
-        """
-        Finds the first compatible extension version based on Target Platform and VSCode compatibility.
-        """
-        for version_info in extension_versions:
-            candidate_platform = version_info.get("targetPlatform", None)
-            if candidate_platform is not None and candidate_platform != target_platform:
-                continue
-            candidate_version = version_info.get("version")
-            candidate_pre_release = next(
-                (
-                    prop.get("value")
-                    for prop in version_info.get("properties", [])
-                    if prop.get("key") == "Microsoft.VisualStudio.Code.PreRelease"
-                ),
-                None,
-            )
-            if candidate_pre_release and not self.allow_pre_release:
-                logger.debug(f"Skipping PreRelease version {candidate_version}")
-                continue
-            engine_version_constraint = next(
-                (
-                    prop.get("value")
-                    for prop in version_info.get("properties", [])
-                    if prop.get("key") == "Microsoft.VisualStudio.Code.Engine"
-                ),
-                None,
-            )
-            if engine_version_constraint:
-                logger.debug(
-                    f"Testing extension version: {candidate_version} with VSCode {self.target_vscode_version} (constraint: {engine_version_constraint})"
-                )
-                engine_version_constraint = self.replace_version_symbol(
-                    engine_version_constraint
-                )
-                try:
-                    self.execute_command(
-                        [
-                            "semver",
-                            self.target_vscode_version,
-                            "-r",
-                            engine_version_constraint,
-                        ]
-                    )
-                    logger.info(f"Compatible version found: {candidate_version}")
-                    return candidate_version
-                except (ValueError, subprocess.CalledProcessError):
-                    logger.debug(
-                        f"Version {candidate_version} is not compatible with VSCode {self.target_vscode_version} (constraint: {engine_version_constraint})."
-                    )
-                continue
-            return candidate_version
-        else:
-            logger.error("Error: not found compatible version.")
-            sys.exit(1)
-
-    def replace_version_symbol(self, version: str) -> str:
-        version = re.sub(r"^\^", ">=", version)
-        return version
-
-    def update_version_for_default_nix(self, content: str, new_version: str):
-        target_name = self.attribute_path.removeprefix("vscode-extensions.")
-        pattern = re.compile(
-            rf"{re.escape(target_name)}\s*=\s*buildVscodeMarketplaceExtension\s*\{{",
-            re.MULTILINE,
-        )
-        match = pattern.search(content)
-        if not match:
-            raise ValueError("Target block not found.")
-        brace_start = content.find("{", match.end() - 1)
-        if brace_start == -1:
-            raise ValueError("Opening brace not found.")
-        count = 0
-        pos = brace_start
-        text_len = len(content)
-        while pos < text_len:
-            if content[pos] == "{":
-                count += 1
-            elif content[pos] == "}":
-                count -= 1
-                if count == 0:
-                    break
-            pos += 1
-        if count != 0:
-            raise ValueError("Braces mismatch.")
-        block_end = pos
-        block_text = content[brace_start : block_end + 1]
-        version_pattern = re.compile(r'(version\s*=\s*")([^"]+)(";)')
-
-        def repl(m):
-            match_version = m.group(2)
-            if self.current_version == match_version:
-                return f"{m.group(1)}{new_version}{m.group(3)}"
-            return m.group(0)
-
-        new_block_text, count_sub = version_pattern.subn(repl, block_text)
-        if count_sub == 0:
-            raise ValueError("No version field updated.")
-        updated_content = (
-            content[:brace_start] + new_block_text + content[block_end + 1 :]
-        )
-        with open(
-            self.override_filename,
-            "w",
-            encoding="utf-8",
-        ) as f:
-            f.write(updated_content)
-
-    def run_nix_update(self, new_version: str, system: str) -> None:
-        """
-        Builds and executes the nix-update command.
-        """
-        if not self.override_filename:
-            self.override_filename = self.execute_command(
-                [
-                    "nix",
-                    "edit",
-                    "--extra-experimental-features",
-                    "nix-command",
-                    "-f",
-                    ".",
-                    self.attribute_path,
-                ],
-                env={**os.environ, "EDITOR": "echo"},
-            )
-            if (
-                "pkgs/applications/editors/vscode/extensions/vscode-utils.nix"
-                in self.override_filename
-            ) and os.path.exists(
-                "pkgs/applications/editors/vscode/extensions/default.nix"
-            ):
-                self.override_filename = (
-                    "pkgs/applications/editors/vscode/extensions/default.nix"
-                )
-        if (
-            new_version != "skip"
-            and "pkgs/applications/editors/vscode/extensions/default.nix"
-            in self.override_filename
-        ):
-            with logger.catch(exception=(IOError, ValueError)):
-                with open(
-                    self.override_filename,
-                    "r",
-                    encoding="utf-8",
-                ) as f:
-                    content = f.read()
-                if content.count(self.current_version) > 1:
-                    self.update_version_for_default_nix(content, new_version)
-                    new_version = "skip"
-        if system not in self.supported_nix_systems:
-            hash = self._get_nix_vscode_extension_src_hash(system)
-            update_command = [
-                "update-source-version",
-                self.attribute_path,
-                self.new_version,
-                hash,
-                f"--system={system}",
-                "--ignore-same-version",
-                "--ignore-same-hash",
-                f"--file={self.override_filename}",
-            ]
-        else:
-            update_command = [
-                "nix-update",
-                self.attribute_path,
-                "--version",
-                new_version,
-                "--override-filename",
-                self.override_filename,
-                "--system",
-                system,
-            ]
-        self.execute_command(update_command)
-
-    def run(self):
-        marketplace_data = self.get_marketplace_extension_data(
-            self.extension_marketplace_id
-        )
-        available_versions = marketplace_data.get("versions", [])
-        logger.info(
-            f"Total versions found for {self.extension_marketplace_id}: {len(available_versions)}"
-        )
-        self.new_version = self.find_compatible_extension_version(
-            available_versions, self.get_target_platform(self.nix_systems[0])
-        )
-        try:
-            self.execute_command(
-                ["semver", self.current_version, "-r", f"<{self.new_version}"]
-            )
-        except subprocess.CalledProcessError:
-            logger.info("Already up to date or new version is older!")
-            sys.exit(0)
-        for i, system in enumerate(self.nix_systems):
-            version = self.new_version if i == 0 else "skip"
-            self.run_nix_update(version, system)
-        if self.commit:
-            self.execute_command(["git", "add", self.override_filename])
-            self.execute_command(
-                [
-                    "git",
-                    "commit",
-                    "-m",
-                    f"{self.attribute_path}: {self.current_version} -> {self.new_version}",
-                ]
-            )
-
-
-if __name__ == "__main__":
-    updater = VSCodeExtensionUpdater()
-    updater.run()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99c189b702a0..0a1091180d9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16688,8 +16688,8 @@ with pkgs;
 
   vscode-extensions = recurseIntoAttrs (callPackage ../applications/editors/vscode/extensions { });
 
-  vscode-extensions-update-script =
-    callPackage ../by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix
+  vscode-extension-update-script =
+    callPackage ../by-name/vs/vscode-extension-update/vscode-extension-update-script.nix
       { };
 
   vscode-js-debug = callPackage ../by-name/vs/vscode-js-debug/package.nix {

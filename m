From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patchAntBuildfilesHook: init
Date: Sat, 09 Mar 2024 15:08:06 +0000
Message-ID: <294516.patch.dcdc1fdccb4a@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516/commits/dcdc1fdccb4a64043cb6694dd5440009163192e2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/patch-ant-buildfiles.sh       | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh

diff --git a/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh b/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh
new file mode 100644
index 000000000000..f5ee7ceff26f
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/patch-ant-buildfiles.sh
@@ -0,0 +1,29 @@
+# Sets the `modificationtime` attribute on the <jar> and <war> ant tasks
+# This is done to make the final archives deterministic
+patchAntBuildfile() {
+    local buildfile="$1"
+    # using `local-name()` ignores the `xmlns` attribute in a parent node
+    @xmlstarlet@ ed --inplace \
+        --var T '//*[local-name()="jar" or local-name()="war"]' \
+        --update '$T/@modificationtime' -v '0' \
+        --insert '$T[not(@modificationtime)]' -t attr -n 'modificationtime' -v '0' \
+        "$buildfile"
+}
+
+patchAntBuildfilesHook() {
+    find -name '*.xml' -type f -print0 |
+        while IFS= read -r -d '' file; do
+            file=$(realpath "$file")
+            # check if the xml file has any <target> nodes inside a top-level <project> node
+            # this is done to only patch ant buildfiles, not just any xml file
+            # using `local-name()` ignores the `xmlns` attribute in the <project> node
+            if @xmlstarlet@ sel -Q -t -c '/*[local-name()="project"]/*[local-name()="target"]' "$file"; then
+                echo "patching ant buildfile $file"
+                patchAntBuildfile "$file"
+            fi
+        done
+}
+
+if [ -z "${dontPatchAntBuildfiles-}" ]; then
+    postPatchHooks+=(patchAntBuildfilesHook)
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e03fbae6b72..12334224580b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18230,6 +18230,13 @@ with pkgs;
   apacheAnt = callPackage ../development/tools/build-managers/apache-ant { };
   ant = apacheAnt;
 
+  patchAntBuildfilesHook = makeSetupHook {
+    name = "patchAntBuildfilesHook";
+    substitutions = {
+      xmlstarlet = lib.escapeShellArg (lib.getExe xmlstarlet);
+    };
+  } ../build-support/setup-hooks/patch-ant-buildfiles.sh;
+
   apacheKafka = apacheKafka_3_5;
   apacheKafka_2_8 = callPackage ../servers/apache-kafka { majorVersion = "2.8"; };
   apacheKafka_3_0 = callPackage ../servers/apache-kafka { majorVersion = "3.0"; };

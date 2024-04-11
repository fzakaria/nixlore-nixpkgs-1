From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: Disallow output changes in installCheck
Date: Thu, 11 Apr 2024 13:29:48 +0000
Message-ID: <303361.patch.5e3590d779cd@nixpkgs.nixlore.dev>
In-Reply-To: <303361@nixpkgs.nixlore.dev>
References: <303361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303361/commits/5e3590d779cde91807fe4fb2cd80d72290dccb20
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will indicate errors in the install script fixed up by the
installed software, or software or configuration that relies on
a writable installation directory.
---
 pkgs/stdenv/generic/setup.sh | 47 ++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 9c918b12f96e..3ff0268390ab 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1499,6 +1499,45 @@ installCheckPhase() {
 }
 
 
+# Summarize the relevant state of a directory. Distinct NARs will produce
+# distinct manifests.
+# Note: these manifests are purely an internal construct of stdenv to verify
+#       that installCheckPhase does not alter outputs.
+unsortedDirectoryManifest() {
+    sha256sum $(find "$1" -type f) \
+        | sed -e 's/\([0-9a-fA-F]\{64\}\)[[:space:]]*\(.*\)/\2: file with contents sha256:\1/'
+    find "$1" -type d -printf '%p: directory\n'
+    find "$1" -type l -printf '%p: symlink to %l\n'
+    find "$1" -type f -executable -printf '%p: executable\n'
+}
+
+# Summarize the state of the outputs, see unsortedDirectoryManifest.
+outputsManifest() {
+    local output
+    for output in $outputs; do
+        unsortedDirectoryManifest "${!output}"
+    done | sort
+}
+
+saveOutputHashes() {
+    outputsManifest >"$TMPDIR/before-installCheck"
+}
+
+checkOutputHashes() {
+    outputsManifest >"$TMPDIR/after-installCheck"
+    if ! diff "$TMPDIR/before-installCheck" "$TMPDIR/after-installCheck" -U0 --color=auto; then
+        cat <<EOF
+ERROR: Files were changed during installCheckPhase.
+       See the output above for the diff from before to after the checks.
+       Please make sure that the installation process prior to the installation
+       checks is complete and that the software is configured not to write to
+       its installation directory.
+EOF
+        false
+    fi
+}
+
+
 distPhase() {
     runHook preDist
 
@@ -1566,6 +1605,10 @@ runPhase() {
 
     local startTime=$(date +"%s")
 
+    if [[ "$curPhase" = installCheckPhase && -z "${allowWriteInInstallCheck:-}" ]]; then
+        saveOutputHashes
+    fi
+
     # Evaluate the variable named $curPhase if it exists, otherwise the
     # function named $curPhase.
     eval "${!curPhase:-$curPhase}"
@@ -1580,6 +1623,10 @@ runPhase() {
 
         cd "${sourceRoot:-.}"
     fi
+
+    if [[ "$curPhase" = installCheckPhase && -z "${allowWriteInInstallCheck:-}" ]]; then
+        checkOutputHashes
+    fi
 }
 
 

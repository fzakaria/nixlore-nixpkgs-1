From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canonicalize-jar: fix and refactor
Date: Tue, 02 Jan 2024 18:29:13 +0000
Message-ID: <278322.patch.baecaa24316f@nixpkgs.nixlore.dev>
In-Reply-To: <278322@nixpkgs.nixlore.dev>
References: <278322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278322/commits/baecaa24316f05e8c4f071e2c4f1d156549c97d2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/java/canonicalize-jar.sh   | 31 +++++++------------
 .../setup-hooks/canonicalize-jars.sh          |  4 +--
 2 files changed, 14 insertions(+), 21 deletions(-)

diff --git a/pkgs/build-support/java/canonicalize-jar.sh b/pkgs/build-support/java/canonicalize-jar.sh
index af010bcd2b26..c7c040a8fd7d 100644
--- a/pkgs/build-support/java/canonicalize-jar.sh
+++ b/pkgs/build-support/java/canonicalize-jar.sh
@@ -1,29 +1,22 @@
 # Canonicalize the manifest & repack with deterministic timestamps.
 canonicalizeJar() {
-    local input='' outer=''
-    input="$(realpath -sm -- "$1")"
-    outer="$(pwd)"
+    local input="$1"
+    echo "canonicalizing $input"
+    # -q|--quiet
+    # -F|--fix: fixes archive when it has some small problems
+    @zip@ -qF "$input" --out "$input.fix"
     # -qq: even quieter
-    @unzip@ -qq "$input" -d "$input-tmp"
-    canonicalizeJarManifest "$input-tmp/META-INF/MANIFEST.MF"
+    # -o: overrides existing files (when there are overlapping files in the archive)
+    @unzip@ -qqo "$input.fix" -d "$input-tmp"
+    rm "$input" "$input.fix"
+    pushd "$input-tmp" >/dev/null
     # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
-    find -- "$input-tmp" -exec touch -t 198001010000.00 {} +
-    rm "$input"
-    pushd "$input-tmp" 2>/dev/null
+    find . -exec touch -t 198001010000.00 {} +
     # -q|--quiet, -r|--recurse-paths
     # -o|--latest-time: canonicalizes overall archive mtime
     # -X|--no-extra: don't store platform-specific extra file attribute fields
-    @zip@ -qroX "$outer/tmp-out.jar" . 2> /dev/null
-    popd 2>/dev/null
+    @zip@ -qroX "$input" .
+    popd >/dev/null
     rm -rf "$input-tmp"
-    mv "$outer/tmp-out.jar" "$input"
 }
 
-# See also the Java specification's JAR requirements:
-# https://docs.oracle.com/javase/8/docs/technotes/guides/jar/jar.html#Notes_on_Manifest_and_Signature_Files
-canonicalizeJarManifest() {
-    local input=''
-    input="$(realpath -sm -- "$1")"
-    (head -n 1 "$input" && tail -n +2 "$input" | sort | grep -v '^\s*$') > "$input-tmp"
-    mv "$input-tmp" "$input"
-}
diff --git a/pkgs/build-support/setup-hooks/canonicalize-jars.sh b/pkgs/build-support/setup-hooks/canonicalize-jars.sh
index 5137bfc94b01..360555bcba9d 100644
--- a/pkgs/build-support/setup-hooks/canonicalize-jars.sh
+++ b/pkgs/build-support/setup-hooks/canonicalize-jars.sh
@@ -7,10 +7,10 @@ fixupOutputHooks+=('if [ -z "$dontCanonicalizeJars" -a -e "$prefix" ]; then cano
 canonicalizeJarsIn() {
   local dir="$1"
   echo "canonicalizing jars in $dir"
-  dir="$(realpath -sm -- "$dir")"
+  find $dir -type f -name '*.jar' -print0 |
   while IFS= read -rd '' f; do
     canonicalizeJar "$f"
-  done < <(find -- "$dir" -type f -name '*.jar' -print0)
+  done
 }
 
 source @canonicalize_jar@

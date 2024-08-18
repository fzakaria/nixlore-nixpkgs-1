From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] stdenv: add applyPatches and support patch directories
Date: Sun, 18 Aug 2024 11:00:22 +0000
Message-ID: <335579.patch.2bf6953f97d5@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579/commits/2bf6953f97d5dbe8af9a86703f69766686c6f91a
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 27 ++++++++++-
 pkgs/stdenv/generic/setup.sh | 94 ++++++++++++++++++++++++++++--------
 2 files changed, 99 insertions(+), 22 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 35330305f189..c2207d61fdb1 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -610,7 +610,7 @@ The unpack phase evaluates the string `$unpackCmd` for any unrecognised file. Th
 
 ### The patch phase {#ssec-patch-phase}
 
-The patch phase applies the list of patches defined in the `patches` variable.
+The patch phase applies the list of patches defined in the `patches` variable using the [`applyPatches`](#fun-applyPatches) function.
 
 #### Variables controlling the patch phase {#variables-controlling-the-patch-phase}
 
@@ -620,7 +620,7 @@ Set to true to skip the patch phase.
 
 ##### `patches` {#var-stdenv-patches}
 
-The list of patches. They must be in the format accepted by the `patch` command, and may optionally be compressed using `gzip` (`.gz`), `bzip2` (`.bz2`) or `xz` (`.xz`).
+The list of patches. They must be in the format accepted by the `patch` command, and may optionally be compressed using `gzip` (`.gz`), `bzip2` (`.bz2`) or `xz` (`.xz`, `.lzma`).
 
 ##### `patchFlags` {#var-stdenv-patchFlags}
 
@@ -1136,6 +1136,29 @@ Example removing all references to the compiler in the output:
 }
 ```
 
+### `applyPatches` [ `-p` \<patch-set\> ... ] [--] [ \<additional-arguments\> ... ] {#fun-applyPatches}
+
+Applies a set of patches to the current directory. Patch files are automatically
+decompressed using `gzip` (`.gz`), `bzip2` (`.bz2`) or `xz` (`.xz`, `.lzma`)
+based on the file name extension. Additional arguments are passed directly to
+the `patch` command.
+
+A patch set is either a path to an individual patch file or a directory containing
+multiple patch files. If a directory contains a `series` file, it is treated as
+a list of patch files to apply. The `series` file lists patch file paths, one
+per line, relative to the patch set directory. Empty lines and comments (lines
+starting with `#`) are ignored. It is an error if a line starts with either `-`
+or `+`.
+
+When processing a directory without a `series` file, only files with standard
+patch extensions `.patch` and `.diff` will be considered for application,
+optionally with compressed file name extension (e.g. `.patch.gz`).
+
+Example:
+```shell
+applyPatches -p patches -- -p1
+```
+
 ### `substitute` \<infile\> \<outfile\> \<subs\> {#fun-substitute}
 
 Performs string substitution on the contents of \<infile\>, writing the result to \<outfile\>. The substitutions in \<subs\> are of the following form:
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 1b4f7a89d358..1358a075df31 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1314,38 +1314,92 @@ unpackPhase() {
     runHook postUnpack
 }
 
+# Docs in doc/stdenv/stdenv.chapter.md
+# See https://nixos.org/manual/nixpkgs/unstable/#fun-applyPatches
+applyPatches() {
+    local -a patchSets=() patchFlags
+    local o OPTIND OPTARG
+    while getopts p: o; do
+        case "$o" in
+            p)
+                patchSets+=( "$OPTARG" )
+                ;;
+        esac
+    done
+    shift $((OPTIND-1))
+    patchFlags=( "$@" )
+
+    local -a patchFiles=()
+    local p
+
+    local -i n
+    local line lines
+    for p in "${patchSets[@]}"; do
+        if [[ -f $p/series ]]; then
+            # We support a simple series file with a list of patches. Empty
+            # lines and comments are ignored. Guards-like conditions (see
+            # guards(1) from quilt) are explicitly forbidden to avoid breaking
+            # changes if support is added in the future.
+            mapfile -t lines <"$p/series"
+            n=0
+            for line in "${lines[@]}"; do
+                case "$line" in
+                -* | +*)
+                    echo "invalid line in patch series file $p/series: $line" >&2
+                    return 1
+                    ;;
+                "" | "#"*)
+                    continue
+                    ;;
+                esac
+                lines[n]=$p/$line
+                n+=1
+            done
+            patchFiles+=( "${lines[@]::n}" )
+        elif [[ -d $p ]]; then
+            # NB nullglob is set in stdenv.
+            patchFiles+=( "$p"/*.{patch,diff}{,.gz,.bz2,.xz,.lzma} )
+        else
+            patchFiles+=( "$p" )
+        fi
+    done
 
-patchPhase() {
-    runHook prePatch
-
-    local -a patchesArray
-    concatTo patchesArray patches
-
-    for i in "${patchesArray[@]}"; do
-        echo "applying patch $i"
-        local uncompress=cat
-        case "$i" in
+    local -a uncompress=()
+    for p in "${patchFiles[@]}"; do
+        echo "applying patch $p"
+        case "$p" in
             *.gz)
-                uncompress="gzip -d"
+                uncompress=(gzip -d)
                 ;;
             *.bz2)
-                uncompress="bzip2 -d"
+                uncompress=(bzip2 -d)
                 ;;
             *.xz)
-                uncompress="xz -d"
+                uncompress=(xz -d)
                 ;;
             *.lzma)
-                uncompress="lzma -d"
+                uncompress=(lzma -d)
                 ;;
         esac
-
-        local -a flagsArray
-        : "${patchFlags:=-p1}"
-        concatTo flagsArray patchFlags
         # "2>&1" is a hack to make patch fail if the decompressor fails (nonexistent patch, etc.)
-        # shellcheck disable=SC2086
-        $uncompress < "$i" 2>&1 | patch "${flagsArray[@]}"
+        if [[ ${#uncompress[@]} -gt 0 ]]; then
+            "${uncompress[@]}" <"$p" 2>&1 | patch "${patchFlags[@]}"
+        else
+            patch "${patchFlags[@]}" <"$p"
+        fi
     done
+}
+
+patchPhase() {
+    runHook prePatch
+
+    : "${patchFlags:=-p1}"
+
+    local -a patchesArray flagsArray
+    concatTo patchesArray patches
+    concatTo flagsArray patchFlags
+
+    applyPatches "${patchesArray[@]/#/-p}" -- "${flagsArray[@]}"
 
     runHook postPatch
 }

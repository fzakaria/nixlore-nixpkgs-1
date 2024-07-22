From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: warn about duplicate programs in PATH
Date: Mon, 22 Jul 2024 10:02:49 +0000
Message-ID: <329117.patch.7a0f5a629d16@nixpkgs.nixlore.dev>
In-Reply-To: <329117@nixpkgs.nixlore.dev>
References: <329117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329117/commits/7a0f5a629d1695181652468039da328152fb0150
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When adding packages to nativeBuildInputs, multiple packages may
provide the same program. This is not always intentional, e.g. for
Darwin, adding cctools package partially overrides tools from stdenv’s
cc attribute (that is provided to derivations as a default native build
input and hence is lower on the search path). Note that we don’t
currently set CC/AR/etc to absolute paths.

This change adds checks right after the PATH is constructed in stdenv’s
setup.sh to warn about duplicate programs on the PATH search path.

Example output:
```console
$ PATH= $(type -P nix) develop --file . gcc

devshell$ _checkDuplicateProgramsInUnixPATH
WARNING: final PATH contains 2 instances of patchelf executable (the first is /nix/store/3928df2h57zwvm6gxin5iswwdhdfmxal-patchelf-0.15.0/bin/patchelf)
WARNING: final PATH contains 2 instances of xz executable (the first is /nix/store/d1ycvz1j109k5i62kdpp9d8w38nq2fhj-xz-5.6.2-bin/bin/xz)

devshell$ NIX_DEBUG=1 _checkDuplicateProgramsInUnixPATH
WARNING: final PATH contains 2 instances of patchelf executable
  patchelf ⇒
    /nix/store/3928df2h57zwvm6gxin5iswwdhdfmxal-patchelf-0.15.0/bin/patchelf
    /nix/store/jkh2cpc9h2pyaayi0pyxb1sw641wk7l8-bootstrap-tools/bin/patchelf
WARNING: final PATH contains 2 instances of xz executable
  xz ⇒
    /nix/store/d1ycvz1j109k5i62kdpp9d8w38nq2fhj-xz-5.6.2-bin/bin/xz
    /nix/store/jkh2cpc9h2pyaayi0pyxb1sw641wk7l8-bootstrap-tools/bin/xz
```

The implementation currently focuses on Unix-like PATH. Windows has a
bit more rules for PATH lookups, but we don’t support Windows as a build
platform. If Nix and Nixpkgs eventually get ported to Windows, the name
of the function should hopefully hint that it should be updated to match
the platform semantics.

For convenience, this change also adds isExecutable function to the
stdenv that checks whether a file has executable file mode bit set.
---
 pkgs/stdenv/generic/setup.sh           | 108 +++++++++++++++++
 pkgs/test/default.nix                  |   1 +
 pkgs/test/stdenv-functions/default.nix | 153 +++++++++++++++++++++++++
 3 files changed, 262 insertions(+)
 create mode 100644 pkgs/test/stdenv-functions/default.nix

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 40bf6554183c..047850a59dcd 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -375,6 +375,13 @@ _addRpathPrefix() {
     fi
 }
 
+# Return success if the specified file has executable file mode bit set.
+# Tested in pkgs/tests/stdenv-functions/default.nix
+isExecutable() {
+    local fn=$1
+    [[ -x $fn && ! -d $fn ]]
+}
+
 # Return success if the specified file is an ELF object.
 isELF() {
     local fn="$1"
@@ -858,6 +865,107 @@ unset _HOST_PATH
 unset _XDG_DATA_DIRS
 
 
+# Check PATH for duplicate programs. Output example (with NIX_DEBUG):
+#
+#   WARNING: final PATH contains 2 instances of foo executable
+#     foo ⇒
+#       /nix/store/.../foo
+#       /nix/store/.../foo
+#
+# Without NIX_DEBUG:
+#
+#   WARNING: final PATH contains 2 instances of foo executable (the first is /nix/store/.../foo)
+#
+# Tested in pkgs/tests/stdenv-functions/default.nix
+_checkDuplicateProgramsInUnixPATH() {
+    local -A executableCounters=()
+    local -A executablePaths=()
+    local -a executableDuplicates=()
+
+    local OLDIFS=$IFS
+    local IFS=:
+    local -a splitPath=($PATH)
+    IFS=$OLDIFS
+
+    local dir filePath fileName
+
+    # Reduce PATH elements (e.g. foo:bar:foo to foo:bar). Note that this does
+    # not handle some cases (it does not perform any lexical path processing).
+    local -a pathArray=()
+    local -A pathElements=()
+    for dir in "${splitPath[@]}"; do
+        if [[ -z $dir ]]; then
+            # PATH element "" means "."
+            dir=.
+        fi
+        if [[ -n ${pathElements[$dir]-} ]]; then
+            continue
+        fi
+        pathElements[$dir]=${#pathArray[@]}
+        pathArray+=("$dir")
+    done
+    unset pathElements splitPath
+
+    # Traverse PATH elements and record duplicate executables.
+    for dir in "${pathArray[@]}"; do
+        for filePath in "$dir"/*; do
+            if ! isExecutable "$filePath"; then
+                continue
+            fi
+            fileName=${filePath##*/}
+            ((executableCounters[$fileName] += 1))
+            if [[ -z ${executablePaths[$fileName]-} ]]; then
+                executablePaths[$fileName]=$filePath
+            fi
+            if ((executableCounters[$fileName] == 2)); then
+                # Bash globs expansions are guaranteed to be in alphabetical
+                # order. Use that instead of an undefined associative arrays
+                # order.
+                executableDuplicates+=("$fileName")
+            fi
+        done
+    done
+
+    # Clean up bookkeeping for non-duplicate executables.
+    for fileName in "${!executableCounters[@]}"; do
+        if ((${executableCounters[$fileName]} > 1)); then
+            continue
+        fi
+        unset 'executableCounters[$fileName]' 'executablePaths[$fileName]'
+    done
+
+    # Print a warning for each duplicate executable (and optionally all
+    # locations if NIX_DEBUG is non-zero).
+    for fileName in "${executableDuplicates[@]}"; do
+        printf 'WARNING: final PATH contains %d instances of %q executable' \
+            ${executableCounters[$fileName]} "$fileName"
+        if ((${NIX_DEBUG:-0} >= 1)); then
+            printf '\n  %q ⇒\n' "$fileName"
+            # We want to print all locations for this file name, but we can’t
+            # have map[string][]string in Bash without dirty workarounds. So
+            # perform a search again.
+            local -i count=${executableCounters[$fileName]}
+            for dir in "${pathArray[@]}"; do
+                filePath=$dir/$fileName
+                if ! isExecutable "$filePath"; then
+                    continue
+                fi
+                printf '    %q\n' "$filePath"
+                if ! ((count -= 1)); then
+                    break
+                fi
+            done
+        else
+            printf ' (the first is %q)\n' \
+                "${executablePaths[$fileName]}"
+        fi
+    done
+}
+if [[ -z ${dontCheckDuplicatePrograms-} && -n ${NIX_LOG_FD-} ]]; then
+    _checkDuplicateProgramsInUnixPATH >&"$NIX_LOG_FD"
+fi
+
+
 # Normalize the NIX_BUILD_CORES variable. The value might be 0, which
 # means that we're supposed to try and auto-detect the number of
 # available CPU cores at run-time.
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 1b7882bcbed3..c0c38d975abb 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -87,6 +87,7 @@ with pkgs;
 
   stdenv-inputs = callPackage ./stdenv-inputs { };
   stdenv = callPackage ./stdenv { };
+  stdenv-functions = callPackage ./stdenv-functions { };
 
   hardeningFlags = recurseIntoAttrs (callPackage ./cc-wrapper/hardening.nix {});
   hardeningFlags-gcc = recurseIntoAttrs (callPackage ./cc-wrapper/hardening.nix {
diff --git a/pkgs/test/stdenv-functions/default.nix b/pkgs/test/stdenv-functions/default.nix
new file mode 100644
index 000000000000..0d5734982453
--- /dev/null
+++ b/pkgs/test/stdenv-functions/default.nix
@@ -0,0 +1,153 @@
+# To run these tests:
+# $ nix build --file . tests.stdenv-functions
+# or
+# $ nix-build -A tests.stdenv-functions
+
+{
+  lib,
+  testers,
+  runCommand,
+  emptyFile,
+}:
+{
+  isExecutable = lib.recurseIntoAttrs {
+    happy = runCommand "isExecutable-happy" { } ''
+      touch f
+      chmod a+x f
+      isExecutable f
+      touch -- "$out"
+    '';
+    emptyFile = runCommand "isExecutable-emptyFile" { } ''
+      touch emptyFile
+      isExecutable emptyFile && {
+        echo 'isExecutable must fail for non-executable files'
+        false
+      }
+      touch -- "$out"
+    '';
+    emptyDirectory = runCommand "isExecutable-emptyDirectory" { } ''
+      mkdir emptyDirectory
+      isExecutable emptyDirectory && {
+        echo 'isExecutable must fail for directories'
+        false
+      }
+      touch -- "$out"
+    '';
+  };
+
+  checkDuplicateProgramsInUnixPATH = lib.recurseIntoAttrs {
+    happy = testers.testEqualContents {
+      assertion = "PATH does not have duplicate programs";
+      expected = emptyFile;
+      actual = runCommand "checkDuplicateProgramsInUnixPATH-happy" { } ''
+        mkdir foo bar
+        touch foo/foo bar/bar
+        chmod a+x foo/foo bar/bar
+        PATH=$PWD/foo:$PWD/bar _checkDuplicateProgramsInUnixPATH >"$out"
+      '';
+    };
+
+    emptyPath = testers.testEqualContents {
+      assertion = "Empty PATH does not have duplicate programs";
+      expected = emptyFile;
+      actual = runCommand "checkDuplicateProgramsInUnixPATH-emptyPath" { } ''
+        PATH= _checkDuplicateProgramsInUnixPATH >"$out"
+      '';
+    };
+
+    emptyPathElement = testers.testEqualContents {
+      assertion = "Empty path element is current working directory";
+      expected = builtins.toFile "checkDuplicateProgramsInUnixPATH-emptyPathElement-golden" ''
+        WARNING: final PATH contains 2 instances of foo executable (the first is ./foo)
+      '';
+      actual = runCommand "checkDuplicateProgramsInUnixPATH-emptyPathElement" { } ''
+        touch foo
+        chmod a+x foo
+        mkdir bar
+        touch bar/foo
+        chmod a+x bar/foo
+        PATH=:$PWD/bar _checkDuplicateProgramsInUnixPATH >"$out"
+      '';
+    };
+
+    nonConsecutiveRepetitionInPathElements = testers.testEqualContents {
+      assertion = "Handles non-consecutive repetition in PATH elements";
+      expected = builtins.toFile "checkDuplicateProgramsInUnixPATH-nonConsecutiveRepetitionInPathElements-golden" ''
+        WARNING: final PATH contains 2 instances of a executable (the first is a1/a)
+      '';
+      actual = runCommand "checkDuplicateProgramsInUnixPATH-nonConsecutiveRepetitionInPathElements" { } ''
+        mkdir a1 && touch a1/a && chmod +x a1/a
+        mkdir a2 && touch a2/a && chmod +x a2/a
+        PATH=a1:a2:a1:a2:a1 _checkDuplicateProgramsInUnixPATH >"$out"
+      '';
+    };
+
+    nonExecutable = testers.testEqualContents {
+      assertion = "Ignores files without executable file mode bit set";
+      expected = emptyFile;
+      actual = runCommand "checkDuplicateProgramsInUnixPATH-nonExecutable" { } ''
+        mkdir upper lower
+        touch {upper,lower}/{foo,bar}
+        chmod a+x upper/foo lower/bar
+        PATH=upper:lower _checkDuplicateProgramsInUnixPATH >"$out"
+      '';
+    };
+
+    pathWithSpaces = testers.testEqualContents {
+      assertion = "Handles PATH and executables with spaces";
+      expected = builtins.toFile "checkDuplicateProgramsInUnixPATH-pathWithSpaces-golden" ''
+        WARNING: final PATH contains 3 instances of c executable (the first is a\ b/c)
+      '';
+      actual = runCommand "checkDuplicateProgramsInUnixPATH-pathWithSpaces" { } ''
+        mkdir 'a b' a b
+        touch 'a b/a b' 'a b/c' a/a a/c b/b b/c
+        chmod a+x 'a b/a b' 'a b/c' a/a a/c b/b b/c
+        PATH='a b':a:b _checkDuplicateProgramsInUnixPATH >"$out"
+      '';
+    };
+
+    debugOutput =
+      let
+        foo = runCommand "foo" { } ''
+          mkdir -p -- "$out/bin"
+          touch -- "$out/bin/foo"
+          chmod a+x -- "$out/bin/foo"
+        '';
+        bar = runCommand "bar" { } ''
+          mkdir -p -- "$out/bin"
+          touch -- "$out/bin/bar"
+          chmod a+x -- "$out/bin/bar"
+        '';
+        foobar = runCommand "foobar" { } ''
+          mkdir -p -- "$out"/bin
+          touch -- "$out"/bin/{foo,bar}
+          chmod a+x -- "$out"/bin/{foo,bar}
+        '';
+      in
+      testers.testEqualContents {
+        assertion = "Empty path element is current working directory";
+        expected =
+          runCommand "checkDuplicateProgramsInUnixPATH-debugOutput-golden" { inherit foobar foo bar; }
+            ''
+              for f in foo bar; do
+                printf "WARNING: final PATH contains 2 instances of $f executable\n"
+                printf "  $f ⇒\n"
+                printf "    %q/bin/$f\n" "$foobar"
+                printf "    %q/bin/$f\n" "''${!f}"
+              done >"$out"
+            '';
+        actual =
+          runCommand "checkDuplicateProgramsInUnixPATH-debugOutput"
+            {
+              testPath = lib.makeBinPath [
+                foobar
+                foo
+                bar
+              ];
+            }
+            ''
+              PATH=$testPath NIX_DEBUG=1 _checkDuplicateProgramsInUnixPATH >"$out"
+            '';
+      };
+  };
+}

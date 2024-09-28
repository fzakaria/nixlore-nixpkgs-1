From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] darcs-to-git: move to by-name; nixfmt
Date: Sat, 28 Sep 2024 12:54:30 +0000
Message-ID: <345092.patch.fde40f4760af@nixpkgs.nixlore.dev>
In-Reply-To: <345092@nixpkgs.nixlore.dev>
References: <345092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345092/commits/fde40f4760af1b90daa5f36c98b8895028f41bed
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darcs-to-git/default.nix                  | 82 ----------------
 pkgs/by-name/da/darcs-to-git/package.nix      | 93 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 93 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/applications/version-management/darcs-to-git/default.nix
 create mode 100644 pkgs/by-name/da/darcs-to-git/package.nix

diff --git a/pkgs/applications/version-management/darcs-to-git/default.nix b/pkgs/applications/version-management/darcs-to-git/default.nix
deleted file mode 100644
index 14348921054b..000000000000
--- a/pkgs/applications/version-management/darcs-to-git/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, ruby, gnugrep, diffutils, git, darcs }:
-
-stdenv.mkDerivation {
-  pname = "darcs-to-git";
-  version = "2015-06-04";
-
-  src = fetchFromGitHub {
-    owner = "purcell";
-    repo = "darcs-to-git";
-    rev = "e5fee32495908fe0f7d700644c7b37347b7a0a5b";
-    sha256 = "sha256-UQI3av+0zj1SNwEonwuk5n2RjZN3+tSJFJuFCjrorFM=";
-  };
-
-  patchPhase = let
-    matchExecution = ''(\<(output_of|system|run)\([^"%]*("|%w\()|^[^"`]*`)'';
-  in ''
-    sed -r -i \
-      -e '1s|^#!.*|#!${ruby}/bin/ruby|' \
-      -e 's!${matchExecution}git\>!\1${git}/bin/git!' \
-      -e 's!${matchExecution}darcs\>!\1${darcs}/bin/darcs!' \
-      -e 's!${matchExecution}diff\>!\1${diffutils}/bin/diff!' \
-      -e 's!\<egrep\>!${gnugrep}/bin/egrep!g' \
-      -e 's!%w\(darcs init\)!%w(${darcs}/bin/darcs init)!' \
-      darcs-to-git
-  '';
-
-  installPhase = ''
-    install -vD darcs-to-git "$out/bin/darcs-to-git"
-  '';
-
-  doCheck = true;
-
-  checkPhase = ''
-    orig_dir="$(pwd)"
-    darcs_repos="$(pwd)/darcs_test_repos"
-    git_repos="$(pwd)/git_test_repos"
-    test_home="$(pwd)/test_home"
-    mkdir "$darcs_repos" "$git_repos" "$test_home"
-    cd "$darcs_repos"
-    ${darcs}/bin/darcs init
-    echo "this is a test file" > new_file1
-    ${darcs}/bin/darcs add new_file1
-    HOME="$test_home" ${darcs}/bin/darcs record -a -m c1 -A none
-    echo "testfile1" > new_file1
-    echo "testfile2" > new_file2
-    ${darcs}/bin/darcs add new_file2
-    HOME="$test_home" ${darcs}/bin/darcs record -a -m c2 -A none
-    ${darcs}/bin/darcs mv new_file2 only_one_file
-    rm -f new_file1
-    HOME="$test_home" ${darcs}/bin/darcs record -a -m c3 -A none
-    cd "$git_repos"
-    HOME="$test_home" PATH= "$orig_dir/darcs-to-git" "$darcs_repos"
-    assertFileContents() {
-      echo -n "File $1 contains '$2'..." >&2
-      if [ "x$(cat "$1")" = "x$2" ]; then
-        echo " passed." >&2
-        return 0
-      else
-        echo " failed: '$(cat "$1")' != '$2'" >&2
-        return 1
-      fi
-    }
-    echo "Checking if converted repository matches original repository:" >&2
-    assertFileContents only_one_file testfile2
-    ${git}/bin/git reset --hard HEAD^
-    assertFileContents new_file1 testfile1
-    assertFileContents new_file2 testfile2
-    ${git}/bin/git reset --hard HEAD^
-    assertFileContents new_file1 "this is a test file"
-    echo "All checks passed." >&2
-    cd "$orig_dir"
-    rm -rf "$darcs_repos" "$git_repos" "$test_home"
-  '';
-
-  meta = {
-    description = "Converts a Darcs repository into a Git repository";
-    homepage = "http://www.sanityinc.com/articles/converting-darcs-repositories-to-git";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    mainProgram = "darcs-to-git";
-  };
-}
diff --git a/pkgs/by-name/da/darcs-to-git/package.nix b/pkgs/by-name/da/darcs-to-git/package.nix
new file mode 100644
index 000000000000..797099a1f712
--- /dev/null
+++ b/pkgs/by-name/da/darcs-to-git/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ruby,
+  gnugrep,
+  diffutils,
+  git,
+  darcs,
+}:
+
+stdenv.mkDerivation {
+  pname = "darcs-to-git";
+  version = "2015-06-04";
+
+  src = fetchFromGitHub {
+    owner = "purcell";
+    repo = "darcs-to-git";
+    rev = "e5fee32495908fe0f7d700644c7b37347b7a0a5b";
+    sha256 = "sha256-UQI3av+0zj1SNwEonwuk5n2RjZN3+tSJFJuFCjrorFM=";
+  };
+
+  patchPhase =
+    let
+      matchExecution = ''(\<(output_of|system|run)\([^"%]*("|%w\()|^[^"`]*`)'';
+    in
+    ''
+      sed -r -i \
+        -e '1s|^#!.*|#!${ruby}/bin/ruby|' \
+        -e 's!${matchExecution}git\>!\1${git}/bin/git!' \
+        -e 's!${matchExecution}darcs\>!\1${darcs}/bin/darcs!' \
+        -e 's!${matchExecution}diff\>!\1${diffutils}/bin/diff!' \
+        -e 's!\<egrep\>!${gnugrep}/bin/egrep!g' \
+        -e 's!%w\(darcs init\)!%w(${darcs}/bin/darcs init)!' \
+        darcs-to-git
+    '';
+
+  installPhase = ''
+    install -vD darcs-to-git "$out/bin/darcs-to-git"
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    orig_dir="$(pwd)"
+    darcs_repos="$(pwd)/darcs_test_repos"
+    git_repos="$(pwd)/git_test_repos"
+    test_home="$(pwd)/test_home"
+    mkdir "$darcs_repos" "$git_repos" "$test_home"
+    cd "$darcs_repos"
+    ${darcs}/bin/darcs init
+    echo "this is a test file" > new_file1
+    ${darcs}/bin/darcs add new_file1
+    HOME="$test_home" ${darcs}/bin/darcs record -a -m c1 -A none
+    echo "testfile1" > new_file1
+    echo "testfile2" > new_file2
+    ${darcs}/bin/darcs add new_file2
+    HOME="$test_home" ${darcs}/bin/darcs record -a -m c2 -A none
+    ${darcs}/bin/darcs mv new_file2 only_one_file
+    rm -f new_file1
+    HOME="$test_home" ${darcs}/bin/darcs record -a -m c3 -A none
+    cd "$git_repos"
+    HOME="$test_home" PATH= "$orig_dir/darcs-to-git" "$darcs_repos"
+    assertFileContents() {
+      echo -n "File $1 contains '$2'..." >&2
+      if [ "x$(cat "$1")" = "x$2" ]; then
+        echo " passed." >&2
+        return 0
+      else
+        echo " failed: '$(cat "$1")' != '$2'" >&2
+        return 1
+      fi
+    }
+    echo "Checking if converted repository matches original repository:" >&2
+    assertFileContents only_one_file testfile2
+    ${git}/bin/git reset --hard HEAD^
+    assertFileContents new_file1 testfile1
+    assertFileContents new_file2 testfile2
+    ${git}/bin/git reset --hard HEAD^
+    assertFileContents new_file1 "this is a test file"
+    echo "All checks passed." >&2
+    cd "$orig_dir"
+    rm -rf "$darcs_repos" "$git_repos" "$test_home"
+  '';
+
+  meta = {
+    description = "Converts a Darcs repository into a Git repository";
+    homepage = "http://www.sanityinc.com/articles/converting-darcs-repositories-to-git";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "darcs-to-git";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b8abbdc9443..a118bd60adca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2133,8 +2133,6 @@ with pkgs;
 
   datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
 
-  darcs-to-git = callPackage ../applications/version-management/darcs-to-git { };
-
   degit = callPackage ../applications/version-management/degit { };
 
   delta = darwin.apple_sdk_11_0.callPackage ../applications/version-management/delta { };

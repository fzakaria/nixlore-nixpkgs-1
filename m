From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fixVersioneerSourcesHook: init
Date: Wed, 18 Jun 2025 13:55:24 +0000
Message-ID: <417859.patch.6b9fa3f1fa2a@nixpkgs.nixlore.dev>
In-Reply-To: <417859@nixpkgs.nixlore.dev>
References: <417859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417859/commits/6b9fa3f1fa2a5266c4062022c175ff19a4ac1391
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a hook that would fix a common issue with projects using Versioneer
on GitHub: when GitHub runs analog of `git archive` to generate an
archive from a tag, it subsitutes `$Format:%d$` with `(HEAD -> main,
tag: the_tag)` when the tag points to the latest commit, but when more
commits are added, it becomes `(tag: the_tag)`, which changes source
hash.

Packages that are either automatically or manually updated early, get
source with this `HEAD -> main` part and so their sources are not
reproducible more often.

Adding this hook to projects that use Versioneer will remove this
`HEAD -> main` part of the description string and make the source
reproducible. Here's how it would look, for example:

  src = fetchFromGitHub {
    owner = "ANCPLabOldenburg";
    repo = "ancp-bids";
    tag = version;
    hash = "sha256-vmw8SAikvbaHnPOthBQxTbyvDwnnZwCOV97aUogIgxw=";
    nativeBuildInputs = [ fixVersioneerSourcesHook ];
  };

I ran into this issue when preparing
https://github.com/NixOS/nixpkgs/pull/416464, the general case of this
issue is described in https://github.com/NixOS/nixpkgs/issues/84312.
---
 .../fi/fixVersioneerSourcesHook/package.nix   | 59 +++++++++++++++++++
 .../fi/fixVersioneerSourcesHook/setup-hook.sh | 18 ++++++
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/fi/fixVersioneerSourcesHook/package.nix
 create mode 100644 pkgs/by-name/fi/fixVersioneerSourcesHook/setup-hook.sh

diff --git a/pkgs/by-name/fi/fixVersioneerSourcesHook/package.nix b/pkgs/by-name/fi/fixVersioneerSourcesHook/package.nix
new file mode 100644
index 000000000000..962051c34dfc
--- /dev/null
+++ b/pkgs/by-name/fi/fixVersioneerSourcesHook/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  makeSetupHook,
+  fetchFromGitHub,
+  fetchzip,
+  fixVersioneerSourcesHook,
+  runCommand,
+}:
+makeSetupHook {
+  name = "fixVersioneerSourcesHook";
+
+  passthru.tests.test =
+    let
+      # An example of a project that uses versioneer
+      src = fetchFromGitHub {
+        owner = "jcrist";
+        repo = "msgspec";
+        tag = "0.19.0";
+        hash = "sha256-CajdPNAkssriY/sie5gR+4k31b3Wd7WzqcsFmrlSoPY=";
+      };
+      # Make a clean tarball out of the source to be fetched by fetchzip later
+      srcClean = runCommand "source-clean.tar.gz" { } ''
+        tar -cf $out -C ${src} .
+      '';
+      # Patch tarball adding a common error produced in GitHub source archives
+      srcDirty = runCommand "source-dirty.tar.gz" { } ''
+        unpackFile ${src}
+        chmod -R u+w source
+        cd source
+        sed -i 's/git_refnames = " (\(.*\))"/git_refnames = " (HEAD -> main, \1)"/' msgspec/_version.py
+        tar -cf $out .
+      '';
+      # Make the result of fetchzip not fixed output to run it with and without hook
+      doFetch =
+        name: src: withHook:
+        (fetchzip {
+          inherit name;
+          url = "file://${src}";
+          stripRoot = false;
+          nativeBuildInputs = lib.optionals withHook [ fixVersioneerSourcesHook ];
+        }).overrideAttrs
+          {
+            outputHashAlgo = null;
+            outputHash = null;
+          };
+    in
+    # Now verify that all these produce the result equal to the clean one
+    runCommand "test-fixVersioneerSourcesHook"
+      {
+        clean = doFetch "clean" srcClean false;
+        cleanWithHook = doFetch "cleanWithHook" srcClean true;
+        dirtyWithHook = doFetch "dirtyWithHook" srcDirty true;
+      }
+      ''
+        diff -ru $clean $cleanWithHook
+        diff -ru $clean $dirtyWithHook
+        touch $out
+      '';
+} ./setup-hook.sh
diff --git a/pkgs/by-name/fi/fixVersioneerSourcesHook/setup-hook.sh b/pkgs/by-name/fi/fixVersioneerSourcesHook/setup-hook.sh
new file mode 100644
index 000000000000..829025f5ace5
--- /dev/null
+++ b/pkgs/by-name/fi/fixVersioneerSourcesHook/setup-hook.sh
@@ -0,0 +1,18 @@
+appendToVar postFetchHooks fixVersioneerSource
+
+fixVersioneerSource() {
+  local versionfile
+  # try pyproject.toml
+  versionfile="$([ -f "$out/pyproject.toml" ] && awk 'match($0, /^versionfile_source ?= ?['"'"'"](.*)['"'"'"]/, m) { print m[1] }' "$out/pyproject.toml" || true)"
+  if [ -z "$versionfile" ]; then
+    echo "'versionfile_source' not found in 'pyproject.toml', trying 'setup.cfg'"
+    # try setup.cfg
+    versionfile="$([ -f "$out/pyproject.toml" ] && awk 'match($0, /^versionfile_source ?= ?(.*)/, m) { print m[1] }' "$out/setup.cfg" || true)"
+    if [ -z "$versionfile" ]; then
+      echo "'versionfile_source' not found in 'setup.cfg'"
+      return
+    fi
+  fi
+  echo "found versionfile_source = $versionfile"
+  sed -i 's/git_refnames = " (.*\(tag:[^,)]*\).*)"/git_refnames = " (\1)"/' "$out/$versionfile"
+}

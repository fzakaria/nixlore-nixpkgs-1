From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildNpmPackage: add gitDepsLockfiles parameter
Date: Tue, 08 Apr 2025 14:34:43 +0000
Message-ID: <397116.patch.50059ef364b7@nixpkgs.nixlore.dev>
In-Reply-To: <397116@nixpkgs.nixlore.dev>
References: <397116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397116/commits/50059ef364b71ed972a139c9236152a2ddfc3689
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetch-npm-deps does not support Git dependencies with install scripts
but no package-lock.json file because they are not reproducible: while
their transitive dependencies _are_ included in the root package's
package-lock.json file, their devDependencies are not and the install
scripts can (and often do) use devDependencies.

Add an option to buildNpmPackage to inject package-json.lock files for
Git dependencies to allow for building NPM packages with Git
dependencies that have install scripts but no package-lock.json without
complicated patching.
---
 .../node/build-npm-package/default.nix        |  9 ++++
 .../node/fetch-npm-deps/default.nix           |  7 +++-
 .../node/fetch-npm-deps/src/parse/mod.rs      | 42 ++++++++++++-------
 .../node-npm-build-npm-package-logic.patch    | 27 ++++++++----
 4 files changed, 62 insertions(+), 23 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 747043e3d12a..8a70578d9216 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -10,6 +10,8 @@
 lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
 
+  excludeDrvArgNames = [ "gitDepsLockfiles" ];
+
   extendDrvArgs =
     finalAttrs:
     {
@@ -32,6 +34,12 @@ lib.extendMkDerivation {
       # Whether to force allow an empty dependency cache.
       # This can be enabled if there are truly no remote dependencies, but generally an empty cache indicates something is wrong.
       forceEmptyCache ? false,
+      # Lock files to be added to Git dependencies.
+      # Git dependencies that have install scripts but no `package-lock.json` file are not reproducible. This attribute set is
+      # used to inject a `package-lock.json` file into a Git dependency. Keys are the `resolved` strings of the dependencies
+      # (they can be found in the `package-lock.json` file of the main package) and values are paths to the `package-lock.json`
+      # files to inject.
+      gitDepsLockfiles ? { },
       # Whether to make the cache writable prior to installing dependencies.
       # Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
       makeCacheWritable ? false,
@@ -56,6 +64,7 @@ lib.extendMkDerivation {
         inherit
           forceGitDeps
           forceEmptyCache
+          gitDepsLockfiles
           src
           srcs
           sourceRoot
diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
index c8c4a9030163..dbe7dc19a72e 100644
--- a/pkgs/build-support/node/fetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-npm-deps/default.nix
@@ -191,6 +191,7 @@
       hash ? "",
       forceGitDeps ? false,
       forceEmptyCache ? false,
+      gitDepsLockfiles ? { },
       nativeBuildInputs ? [ ],
       ...
     }@args:
@@ -208,9 +209,12 @@
 
       forceGitDeps_ = lib.optionalAttrs forceGitDeps { FORCE_GIT_DEPS = true; };
       forceEmptyCache_ = lib.optionalAttrs forceEmptyCache { FORCE_EMPTY_CACHE = true; };
+      gitDepsLockfiles_ = lib.mapAttrs' (
+        name: value: lib.nameValuePair ("NIX_NODEJS_BUILDNPMPACKAGE_LOCKFILE_" + name) value
+      ) gitDepsLockfiles;
     in
     stdenvNoCC.mkDerivation (
-      args
+      (lib.removeAttrs args [ "gitDepsLockfiles" ])
       // {
         inherit name;
 
@@ -261,5 +265,6 @@
       // hash_
       // forceGitDeps_
       // forceEmptyCache_
+      // gitDepsLockfiles_
     );
 }
diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
index 0bca33f03915..fe5e0478a640 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/parse/mod.rs
@@ -4,8 +4,9 @@ use log::{debug, info};
 use rayon::prelude::*;
 use serde_json::{Map, Value};
 use std::{
-    fs,
+    env, fs,
     io::Write,
+    path::PathBuf,
     process::{Command, Stdio},
 };
 use tempfile::{tempdir, TempDir};
@@ -38,20 +39,20 @@ pub fn lockfile(
 
     let mut new = Vec::new();
 
-    for pkg in packages
-        .iter()
-        .filter(|p| matches!(p.specifics, Specifics::Git { .. }))
-    {
-        let dir = match &pkg.specifics {
-            Specifics::Git { workdir } => workdir,
-            Specifics::Registry { .. } => unimplemented!(),
+    for pkg in &packages {
+        let Specifics::Git {
+            workdir,
+            lockfile_path,
+        } = &pkg.specifics
+        else {
+            continue;
         };
 
-        let path = dir.path().join("package");
+        let path = workdir.path().join("package");
 
         info!("recursively parsing lockfile for {} at {path:?}", pkg.name);
 
-        let lockfile_contents = fs::read_to_string(path.join("package-lock.json"));
+        let lockfile_contents = fs::read_to_string(lockfile_path);
 
         let package_json_path = path.join("package.json");
         let mut package_json: Map<String, Value> =
@@ -109,8 +110,13 @@ pub struct Package {
 
 #[derive(Debug)]
 enum Specifics {
-    Registry { integrity: lock::Hash },
-    Git { workdir: TempDir },
+    Registry {
+        integrity: lock::Hash,
+    },
+    Git {
+        workdir: TempDir,
+        lockfile_path: PathBuf,
+    },
 }
 
 impl Package {
@@ -151,9 +157,17 @@ impl Package {
                     );
                 }
 
+                let lockfile_var = format!("NIX_NODEJS_BUILDNPMPACKAGE_LOCKFILE_{resolved}");
+                let lockfile_path = env::var_os(lockfile_var)
+                    .map(PathBuf::from)
+                    .unwrap_or_else(|| tar_path.join("package-lock.json").to_path_buf());
+
                 resolved = hosted;
 
-                Specifics::Git { workdir }
+                Specifics::Git {
+                    workdir,
+                    lockfile_path,
+                }
             }
             None => Specifics::Registry {
                 integrity: pkg
@@ -174,7 +188,7 @@ impl Package {
     pub fn tarball(&self) -> anyhow::Result<Vec<u8>> {
         match &self.specifics {
             Specifics::Registry { .. } => Ok(util::get_url_body_with_retry(&self.url)?),
-            Specifics::Git { workdir } => Ok(Command::new("tar")
+            Specifics::Git { workdir, .. } => Ok(Command::new("tar")
                 .args([
                     "--sort=name",
                     "--mtime=@0",
diff --git a/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch b/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
index a24ab07a3d80..704704bce6e7 100644
--- a/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
+++ b/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
@@ -4,8 +4,9 @@ This introduces fixes for 4 issues:
 
 1. When node-gyp is included as a dependency in a project, any scripts that run it will not use the copy included in Node. This is problematic because we patch node-gyp to work without xcbuild on Darwin, leading to these packages failing to build with a sandbox on Darwin.
 2. When a Git dependency contains install scripts, it has to be built just like any other package. Thus, we need to patch shebangs appropriately, just like in npmConfigHook.
-3. We get useless warnings that clog up logs when using a v1 lockfile, so we silence them.
-4. npm looks at a hidden lockfile to determine if files have binaries to link into `node_modules/.bin`. When using a v1 lockfile offline, this lockfile does not contain enough info, leading to binaries for packages such as Webpack not being available to scripts. We used to work around this by making npm ignore the hidden lockfile by creating a file, but now we just disable the code path entirely.
+3. A Git dependency with install scripts but no lockfile cannot be installed reproducibly, so we add a way to inject a lockfile from fetchNpmDeps.
+4. We get useless warnings that clog up logs when using a v1 lockfile, so we silence them.
+5. npm looks at a hidden lockfile to determine if files have binaries to link into `node_modules/.bin`. When using a v1 lockfile offline, this lockfile does not contain enough info, leading to binaries for packages such as Webpack not being available to scripts. We used to work around this by making npm ignore the hidden lockfile by creating a file, but now we just disable the code path entirely.
 
 To update:
 1. Run `git diff` from an npm checkout
@@ -42,13 +43,22 @@ diff --git a/deps/npm/node_modules/pacote/lib/git.js b/deps/npm/node_modules/pac
 index 1fa8b1f96..a026bb50d 100644
 --- a/deps/npm/node_modules/pacote/lib/git.js
 +++ b/deps/npm/node_modules/pacote/lib/git.js
-@@ -188,6 +188,24 @@ class GitFetcher extends Fetcher {
+@@ -188,6 +188,34 @@ class GitFetcher extends Fetcher {
        }
        noPrepare.push(this.resolved)
  
 +      if (process.env['NIX_NODEJS_BUILDNPMPACKAGE']) {
++        const fs = require('node:fs/promises')
++        const path = require('node:path')
 +        const spawn = require('@npmcli/promise-spawn')
 +
++        // allow injecting a package-lock.json file at this point for
++        // reproducibility.
++        const lockfile = process.env['NIX_NODEJS_BUILDNPMPACKAGE_LOCKFILE_' + this.resolved]
++        const copy = lockfile ?
++          fs.copyFile(lockfile, path.join(dir, 'package-lock.json')) :
++          Promise.resolve()
++
 +        const npmWithNixFlags = (args, cmd) => spawn('bash', ['-c', 'npm ' + args + ` $npm${cmd}Flags "$\{npm${cmd}FlagsArray[@]}" $npmFlags "$\{npmFlagsArray[@]}" || [ -n "$forceGitDeps" ]`], { cwd: dir, env: { ...process.env, _PACOTE_NO_PREPARE_: noPrepare.join('\n') } }, { message: `\`npm ${args}\` failed` })
 +        const patchShebangs = () => spawn('bash', ['-c', 'source $stdenv/setup; patchShebangs node_modules'], { cwd: dir })
 +
@@ -57,11 +67,12 @@ index 1fa8b1f96..a026bb50d 100644
 +        //
 +        // We ignore this.npmConfig to maintain an environment that's as close
 +        // to the rest of the build as possible.
-+        return spawn('bash', ['-c', '$prefetchNpmDeps --fixup-lockfile package-lock.json || [ -n "$forceGitDeps" ]'], { cwd: dir })
-+        .then(() => npmWithNixFlags('ci --ignore-scripts', 'Install'))
-+        .then(patchShebangs)
-+        .then(() => npmWithNixFlags('rebuild', 'Rebuild'))
-+        .then(patchShebangs)
++        return copy
++          .then(() => spawn('bash', ['-c', '$prefetchNpmDeps --fixup-lockfile package-lock.json || [ -n "$forceGitDeps" ]'], { cwd: dir }))
++          .then(() => npmWithNixFlags('ci --ignore-scripts', 'Install'))
++          .then(patchShebangs)
++          .then(() => npmWithNixFlags('rebuild', 'Rebuild'))
++          .then(patchShebangs)
 +      }
 +
        // the DirFetcher will do its own preparation to run the prepare scripts

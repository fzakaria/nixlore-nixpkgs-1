From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodejs: patchShebang Git dependencies' code
Date: Tue, 08 Apr 2025 14:34:44 +0000
Message-ID: <397116.patch.884765de3b68@nixpkgs.nixlore.dev>
In-Reply-To: <397116@nixpkgs.nixlore.dev>
References: <397116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397116/commits/884765de3b689e19f501424484885367a083f940
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is about the handling of NPM packages' dependencies that are
specified in the form of a Git repository instead of a tarball on the
NPM registry when inside a buildNpmPackage derivation.

Sometimes, those dependencies have install scripts with shebangs that
don't work on NixOS. For example, see
https://github.com/overleaf/codemirror-emacs/blob/7b2b409ed2ed081224bfe3c1726bdc9a43ab9205/bin/build.js.

Therefore, modify the NPM patch to also run patchShebang at the root of
the Git clone of the dependency before running "npm ci".
---
 .../web/nodejs/node-npm-build-npm-package-logic.patch    | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch b/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
index 704704bce6e7..f9ae549b7782 100644
--- a/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
+++ b/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch
@@ -43,7 +43,7 @@ diff --git a/deps/npm/node_modules/pacote/lib/git.js b/deps/npm/node_modules/pac
 index 1fa8b1f96..a026bb50d 100644
 --- a/deps/npm/node_modules/pacote/lib/git.js
 +++ b/deps/npm/node_modules/pacote/lib/git.js
-@@ -188,6 +188,34 @@ class GitFetcher extends Fetcher {
+@@ -188,6 +188,35 @@ class GitFetcher extends Fetcher {
        }
        noPrepare.push(this.resolved)
  
@@ -60,7 +60,7 @@ index 1fa8b1f96..a026bb50d 100644
 +          Promise.resolve()
 +
 +        const npmWithNixFlags = (args, cmd) => spawn('bash', ['-c', 'npm ' + args + ` $npm${cmd}Flags "$\{npm${cmd}FlagsArray[@]}" $npmFlags "$\{npmFlagsArray[@]}" || [ -n "$forceGitDeps" ]`], { cwd: dir, env: { ...process.env, _PACOTE_NO_PREPARE_: noPrepare.join('\n') } }, { message: `\`npm ${args}\` failed` })
-+        const patchShebangs = () => spawn('bash', ['-c', 'source $stdenv/setup; patchShebangs node_modules'], { cwd: dir })
++        const patchShebangs = path => spawn('bash', ['-c', 'source $stdenv/setup; patchShebangs ' + path], { cwd: dir })
 +
 +        // the DirFetcher will do its own preparation to run the prepare scripts
 +        // All we have to do is put the deps in place so that it can succeed.
@@ -69,10 +69,11 @@ index 1fa8b1f96..a026bb50d 100644
 +        // to the rest of the build as possible.
 +        return copy
 +          .then(() => spawn('bash', ['-c', '$prefetchNpmDeps --fixup-lockfile package-lock.json || [ -n "$forceGitDeps" ]'], { cwd: dir }))
++          .then(() => patchShebangs('.'))
 +          .then(() => npmWithNixFlags('ci --ignore-scripts', 'Install'))
-+          .then(patchShebangs)
++          .then(() => patchShebangs('node_modules'))
 +          .then(() => npmWithNixFlags('rebuild', 'Rebuild'))
-+          .then(patchShebangs)
++          .then(() => patchShebangs('node_modules'))
 +      }
 +
        // the DirFetcher will do its own preparation to run the prepare scripts

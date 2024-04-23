From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] testers.testVersion: add exitCode parameter
Date: Tue, 23 Apr 2024 15:12:54 +0000
Message-ID: <306307.patch.bdd8ea168263@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/bdd8ea1682638bd3194dfa083af8331f88f60e1e
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some programs exit with non-zero exit code for some reason. It should still be
possible to run the version smoke check in that case.
---
 doc/build-helpers/testers.chapter.md   | 1 +
 pkgs/build-support/testers/default.nix | 8 +++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 3673b8e2b871..9735cd4b5973 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -89,6 +89,7 @@ A common usage of the `version` attribute is to specify `version = "v${version}"
 
 By default, the executable name is derived from the package's `meta.mainProgram` or, failing that, `pname` or `name`. It can be explicitly declared using the `executable` parameter.
 The command ran to test the version can be fully customised via the `command` parameter. This voids the effect of `executable` and `parameter`.
+The version check only succeeds if the command ran exits with exit code 0. The `exitCode` parameter can be customised in case the program returns a different exit code when ran with the version parameter.
 
 :::
 
diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 0f695474581d..ce58ea6a348c 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -61,8 +61,14 @@
       executable ? package.meta.mainProgram or package.pname or package.name,
       command ? "${executable} ${parameter}",
       version ? package.version,
+      exitCode ? 0,
     }: runCommand "${package.name}-test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''
-      if output=$(${command} 2>&1); then
+      set +e
+      output=$(${command} 2>&1)
+      exitCode=$?
+      set -e
+
+      if [ $exitCode == ${toString exitCode} ]; then
         if grep -Fw -- "${version}" - <<< "$output"; then
           echo "$output" > $out
         else

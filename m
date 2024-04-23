From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] testers.testVersion: add parameter and executable parameters
Date: Tue, 23 Apr 2024 15:12:50 +0000
Message-ID: <306307.patch.dc51dfe6c373@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/dc51dfe6c3733bf23243c86c9d62c3cbf0690014
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When any aspect of the command to show the version needed to change, the entire
command would have to be declared in full. This allows directly customising
those aspects individually.
---
 doc/build-helpers/testers.chapter.md   | 5 ++++-
 pkgs/build-support/testers/default.nix | 4 +++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index b734cbbbd4e2..3673b8e2b871 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -81,12 +81,15 @@ A common usage of the `version` attribute is to specify `version = "v${version}"
 
   passthru.tests.version = testers.testVersion {
     package = leetcode-cli;
-    command = "leetcode -V";
+    parameter = "-V";
     version = "leetcode ${version}";
   };
 }
 ```
 
+By default, the executable name is derived from the package's `meta.mainProgram` or, failing that, `pname` or `name`. It can be explicitly declared using the `executable` parameter.
+The command ran to test the version can be fully customised via the `command` parameter. This voids the effect of `executable` and `parameter`.
+
 :::
 
 ## `testBuildFailure` {#tester-testBuildFailure}
diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 362622d9b7ee..1ea764b8dff3 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -57,7 +57,9 @@
   # or doc/builders/testers.chapter.md
   testVersion =
     { package,
-      command ? "${package.meta.mainProgram or package.pname or package.name} --version",
+      parameter ? "--version",
+      executable ? package.meta.mainProgram or package.pname or package.name,
+      command ? "${executable} ${parameter}",
       version ? package.version,
     }: runCommand "${package.name}-test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''
       if output=$(${command} 2>&1); then

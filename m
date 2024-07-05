From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixosTests.docker-tools-nix-shell: Enable on aarch64-linux
Date: Fri, 05 Jul 2024 11:16:57 +0000
Message-ID: <324789.patch.b5389e2ae9ce@nixpkgs.nixlore.dev>
In-Reply-To: <324789@nixpkgs.nixlore.dev>
References: <324789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324789/commits/b5389e2ae9cef0dfacbdb0aad492f39d6b9397b7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docker-tools test, where this originates, was not run on aarch64-linux, but this is an artifact of its age more so than anything else.

Co-authored-by: Ivan Trubach <mr.trubach@icloud.com>
---
 nixos/tests/all-tests.nix                          |  2 +-
 .../dev-shell-tools/tests/default.nix              | 14 ++------------
 2 files changed, 3 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e7d6b7a6290d..b69b22c15b85 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -264,7 +264,7 @@ in {
   docker-rootless = handleTestOn ["aarch64-linux" "x86_64-linux"] ./docker-rootless.nix {};
   docker-registry = handleTest ./docker-registry.nix {};
   docker-tools = handleTestOn ["x86_64-linux"] ./docker-tools.nix {};
-  docker-tools-nix-shell = runTestOn ["x86_64-linux"] ./docker-tools-nix-shell.nix;
+  docker-tools-nix-shell = runTest ./docker-tools-nix-shell.nix;
   docker-tools-cross = handleTestOn ["x86_64-linux" "aarch64-linux"] ./docker-tools-cross.nix {};
   docker-tools-overlay = handleTestOn ["x86_64-linux"] ./docker-tools-overlay.nix {};
   documize = handleTest ./documize.nix {};
diff --git a/pkgs/build-support/dev-shell-tools/tests/default.nix b/pkgs/build-support/dev-shell-tools/tests/default.nix
index fa52a20e8b89..06ef7e393e32 100644
--- a/pkgs/build-support/dev-shell-tools/tests/default.nix
+++ b/pkgs/build-support/dev-shell-tools/tests/default.nix
@@ -13,23 +13,13 @@ let
     concatLines
     escapeShellArg
     isString
-    mapAttrs
     mapAttrsToList
     ;
 in
 lib.recurseIntoAttrs {
 
-  nixos = lib.recurseIntoAttrs (
-    # This should have been a simple optioanlAttrs, but release.nix is very picky.
-    # > cannot find attribute `tests.devShellTools.nixos.docker-tools-nix-shell'
-    let
-      tests = {
-        inherit (nixosTests) docker-tools-nix-shell;
-      };
-    in
-    if stdenv.hostPlatform.system == "x86_64-linux" then tests else
-      mapAttrs (k: v: emptyFile) tests
-  );
+  # nix-build -A tests.devShellTools.nixos
+  nixos = nixosTests.docker-tools-nix-shell;
 
   # nix-build -A tests.devShellTools.valueToString
   valueToString =

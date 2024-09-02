From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs/importNpmLock: init source overrides option
Date: Mon, 02 Sep 2024 09:34:00 +0000
Message-ID: <338973.patch.34b7d209bb3c@nixpkgs.nixlore.dev>
In-Reply-To: <338973@nixpkgs.nixlore.dev>
References: <338973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338973/commits/34b7d209bb3c5431971722f9617a246a7061f3c0
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/import-npm-lock/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index 48057ec8891e..3c26b98d3992 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -72,6 +72,10 @@ lib.fix (self: {
     # Example: { "node_modules/axios" = { curlOptsList = [ "--verbose" ]; }; }
     # This will download the axios package with curl's verbose option.
     , fetcherOpts ?  {}
+    # A map from node_module path to an alternative package to use instead of fetching the source in package-lock.json.
+    # Example: { "node_modules/axios" = stdenv.mkDerivation { ... }; }
+    # This is usefull if you want to inject custom sources for a specific package.
+    , packageSourceOverrides ? {}
     }:
     let
       mapLockDependencies =
@@ -94,10 +98,10 @@ lib.fix (self: {
           mapAttrs
             (modulePath: module:
               let
-                src = fetchModule {
+                src = packageSourceOverrides.${modulePath} or (fetchModule {
                   inherit module npmRoot;
                   fetcherOpts = fetcherOpts.${modulePath} or {};
-                };
+                });
               in
               cleanModule module
               // lib.optionalAttrs (src != null) {

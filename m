From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] beets: Remove <2.2.0 conditionals
Date: Wed, 14 May 2025 12:03:22 +0000
Message-ID: <407003.patch.522dee299270@nixpkgs.nixlore.dev>
In-Reply-To: <407003@nixpkgs.nixlore.dev>
References: <407003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407003/commits/522dee2992701669db9cf1cf71330bddb6816f63
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/builtin-plugins.nix | 3 ---
 pkgs/tools/audio/beets/common.nix          | 4 ----
 2 files changed, 7 deletions(-)

diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
index ece354ab29e7..432780d0455c 100644
--- a/pkgs/tools/audio/beets/builtin-plugins.nix
+++ b/pkgs/tools/audio/beets/builtin-plugins.nix
@@ -171,9 +171,6 @@
     flask-cors
   ];
   zero = { };
-}
-# NOTE: There will be no need for this conditional once beets is updated.
-// lib.optionalAttrs (lib.versionAtLeast version "2.2.0-unstable-2025-03-12") {
   _typing = {
     testPaths = [ ];
   };
diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index d06e10494b59..c914a44ef616 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -101,8 +101,6 @@ python3Packages.buildPythonApplication {
       pyyaml
       unidecode
       typing-extensions
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "2.2.0-unstable-2025-03-12") [
       lap
     ]
     ++ (concatMap (p: p.propagatedBuildInputs) (attrValues enabledPlugins));
@@ -151,8 +149,6 @@ python3Packages.buildPythonApplication {
       mock
       rarfile
       responses
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "2.2.0-unstable-2025-03-12") [
       requests-mock
     ]
     ++ [

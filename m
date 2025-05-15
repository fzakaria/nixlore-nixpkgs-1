From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] minor fixes
Date: Thu, 15 May 2025 19:12:21 +0000
Message-ID: <407434.patch.9dae27044994@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/9dae27044994944e4c343f4c77a3828fba25fa25
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md    |  5 +++++
 .../deno/fetch-deno-deps/default.nix              | 15 +++++++++------
 pkgs/test/build-deno-package/shell.nix            |  2 +-
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 96865722a9b8..a925546d3944 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -1001,6 +1001,11 @@ It's possible to compile a Deno project to a single binary using `deno compile`.
 The binary will be named like the `.name` property in `deno.json`, if available,
 or the `name` attribute of the derivation.
 
+:::{.caution}
+When using packages with a `npm:` specifier, the resulting binary will not be reproducible.
+See [this issue](https://github.com/denoland/deno/issues/29619) for more information.
+:::
+
 Related options:
 
 *`hostPlatform`* (String; optional)
diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index 3b73781a43d2..61cde63c3c20 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -117,12 +117,15 @@
 
               # There are various small databases used by deno for caching that
               # we can simply delete.
-              find -L ./node_modules -name '*cache_v2-shm' -type f | xargs rm -f
-              find -L ./node_modules -name '*cache_v2-wal' -type f | xargs rm -f
-              find -L ./node_modules -name 'dep_analysis_cache_v2' -type f | xargs rm -f
-              find -L ./node_modules -name 'node_analysis_cache_v2' -type f | xargs rm -f
-              find -L ./node_modules -name v8_code_cache_v2 -type f | xargs rm -f
-              rm -f ./node_modules/.deno/.deno.lock.poll
+              if [[ -d "./node_modules" ]]; then
+                find -L ./node_modules -name '*cache_v2-shm' -type f | xargs rm -f
+                find -L ./node_modules -name '*cache_v2-wal' -type f | xargs rm -f
+                find -L ./node_modules -name 'dep_analysis_cache_v2' -type f | xargs rm -f
+                find -L ./node_modules -name 'node_analysis_cache_v2' -type f | xargs rm -f
+                find -L ./node_modules -name v8_code_cache_v2 -type f | xargs rm -f
+                rm -f ./node_modules/.deno/.deno.lock.poll
+              fi
+
               rm -f "$DENO_DIR"/dep_analysis_cache_v2-shm
               rm -f "$DENO_DIR"/dep_analysis_cache_v2-wal
               rm -f "$DENO_DIR"/dep_analysis_cache_v2
diff --git a/pkgs/test/build-deno-package/shell.nix b/pkgs/test/build-deno-package/shell.nix
index c04bf6d5da2d..4f34fa2db640 100644
--- a/pkgs/test/build-deno-package/shell.nix
+++ b/pkgs/test/build-deno-package/shell.nix
@@ -1,5 +1,5 @@
 let
-  pkgs = import <nixpkgs> { };
+  pkgs = import ../../../default.nix { };
 in
 pkgs.mkShell {
   buildInputs = [ pkgs.deno ];

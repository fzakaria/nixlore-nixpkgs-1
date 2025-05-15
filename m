From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] fix: cleanup deno.lock of pruneRegistries script
Date: Thu, 15 May 2025 19:12:28 +0000
Message-ID: <407434.patch.9d785861a7da@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/9d785861a7da681330159eda7296b252af3eb5e3
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/build-deno-package/default.nix        |  2 --
 .../deno/fetch-deno-deps/deno.json             |  4 +---
 .../deno/fetch-deno-deps/deno.lock             | 18 +++++++++++-------
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/deno/build-deno-package/default.nix b/pkgs/build-support/deno/build-deno-package/default.nix
index d29bc07acd43..4059843ac421 100644
--- a/pkgs/build-support/deno/build-deno-package/default.nix
+++ b/pkgs/build-support/deno/build-deno-package/default.nix
@@ -8,7 +8,6 @@
   jq,
   fetchDenoDeps,
   buildPackages,
-  breakpointHook,
   lib,
 }:
 {
@@ -156,7 +155,6 @@ stdenvNoCC.mkDerivation (
       diffutils
       zip
       jq
-      breakpointHook
     ];
 
     DENO_DIR = denoDir;
diff --git a/pkgs/build-support/deno/fetch-deno-deps/deno.json b/pkgs/build-support/deno/fetch-deno-deps/deno.json
index 967ec0fdc4e0..b658546e4b31 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/deno.json
+++ b/pkgs/build-support/deno/fetch-deno-deps/deno.json
@@ -3,8 +3,6 @@
   "imports": {
     "@std/assert": "jsr:@std/assert@1.0.13",
     "@std/cli": "jsr:@std/cli@1.0.16",
-    "@std/fs": "jsr:@std/fs@1.0.16",
-    "@std/path": "jsr:@std/path@1.0.9",
-    "ini": "npm:ini@5.0.0"
+    "@std/fs": "jsr:@std/fs@1.0.16"
   }
 }
diff --git a/pkgs/build-support/deno/fetch-deno-deps/deno.lock b/pkgs/build-support/deno/fetch-deno-deps/deno.lock
index 48d7cb9d78e4..7791e3142212 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/deno.lock
+++ b/pkgs/build-support/deno/fetch-deno-deps/deno.lock
@@ -1,5 +1,5 @@
 {
-  "version": "4",
+  "version": "5",
   "specifiers": {
     "jsr:@std/assert@1.0.13": "1.0.13",
     "jsr:@std/cli@1.0.16": "1.0.16",
@@ -7,7 +7,7 @@
     "jsr:@std/internal@^1.0.6": "1.0.7",
     "jsr:@std/path@1.0.9": "1.0.9",
     "jsr:@std/path@^1.0.8": "1.0.9",
-    "npm:ini@5.0.0": "5.0.0"
+    "npm:@types/node@*": "22.15.15"
   },
   "jsr": {
     "@std/assert@1.0.13": {
@@ -33,17 +33,21 @@
     }
   },
   "npm": {
-    "ini@5.0.0": {
-      "integrity": "sha512-+N0ngpO3e7cRUWOJAS7qw0IZIVc6XPrW4MlFBdD066F2L4k1L6ker3hLqSq7iXxU5tgS4WGkIUElWn5vogAEnw=="
+    "@types/node@22.15.15": {
+      "integrity": "sha512-R5muMcZob3/Jjchn5LcO8jdKwSCbzqmPB6ruBxMcf9kbxtniZHP327s6C37iOfuw8mbKK3cAQa7sEl7afLrQ8A==",
+      "dependencies": [
+        "undici-types"
+      ]
+    },
+    "undici-types@6.21.0": {
+      "integrity": "sha512-iwDZqg0QAGrg9Rav5H4n0M64c3mkR59cJ6wQp+7C4nI0gsmExaedaYLNO44eT4AtBBwjbTiGPMlt2Md0T9H9JQ=="
     }
   },
   "workspace": {
     "dependencies": [
       "jsr:@std/assert@1.0.13",
       "jsr:@std/cli@1.0.16",
-      "jsr:@std/fs@1.0.16",
-      "jsr:@std/path@1.0.9",
-      "npm:ini@5.0.0"
+      "jsr:@std/fs@1.0.16"
     ]
   }
 }

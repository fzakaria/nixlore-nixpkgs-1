From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firebase-tools: 1.3.29.1 -> 13.29.2
Date: Sat, 25 Jan 2025 21:07:45 +0000
Message-ID: <376801.patch.01463412255f@nixpkgs.nixlore.dev>
In-Reply-To: <376801@nixpkgs.nixlore.dev>
References: <376801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376801/commits/01463412255f70a1f6b5fc9752f36ac99a7debe8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/firebase-tools/001-override-nan.patch  | 54 -------------------
 pkgs/by-name/fi/firebase-tools/package.nix    | 17 ++----
 2 files changed, 3 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/fi/firebase-tools/001-override-nan.patch

diff --git a/pkgs/by-name/fi/firebase-tools/001-override-nan.patch b/pkgs/by-name/fi/firebase-tools/001-override-nan.patch
deleted file mode 100644
index 5da013133fb1..000000000000
--- a/pkgs/by-name/fi/firebase-tools/001-override-nan.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-diff --git a/npm-shrinkwrap.json b/npm-shrinkwrap.json
-index da429c128..9c69ec8cb 100644
---- a/npm-shrinkwrap.json
-+++ b/npm-shrinkwrap.json
-@@ -14637,9 +14637,10 @@
-       }
-     },
-     "node_modules/nan": {
--      "version": "2.17.0",
--      "resolved": "https://registry.npmjs.org/nan/-/nan-2.17.0.tgz",
--      "integrity": "sha512-2ZTgtl0nJsO0KQCjEpxcIr5D+Yv90plTitZt9JBfQvVJDS5seMl3FOvsh3+9CoYWXf/1l5OaZzzF6nDm4cagaQ==",
-+      "version": "2.22.0",
-+      "resolved": "https://registry.npmjs.org/nan/-/nan-2.22.0.tgz",
-+      "integrity": "sha512-nbajikzWTMwsW+eSsNm3QwlOs7het9gGJU5dDZzRTQGk03vyBOauxgI4VakDzE0PtsGTmXPsXTbbjVhRwR5mpw==",
-+      "license": "MIT",
-       "optional": true
-     },
-     "node_modules/nanoid": {
-@@ -31852,9 +31853,9 @@
-       }
-     },
-     "nan": {
--      "version": "2.17.0",
--      "resolved": "https://registry.npmjs.org/nan/-/nan-2.17.0.tgz",
--      "integrity": "sha512-2ZTgtl0nJsO0KQCjEpxcIr5D+Yv90plTitZt9JBfQvVJDS5seMl3FOvsh3+9CoYWXf/1l5OaZzzF6nDm4cagaQ==",
-+      "version": "2.22.0",
-+      "resolved": "https://registry.npmjs.org/nan/-/nan-2.22.0.tgz",
-+      "integrity": "sha512-nbajikzWTMwsW+eSsNm3QwlOs7het9gGJU5dDZzRTQGk03vyBOauxgI4VakDzE0PtsGTmXPsXTbbjVhRwR5mpw==",
-       "optional": true
-     },
-     "nanoid": {
-@@ -33672,7 +33673,7 @@
-       "optional": true,
-       "requires": {
-         "install-artifact-from-github": "^1.3.1",
--        "nan": "^2.17.0",
-+        "nan": "^2.22.0",
-         "node-gyp": "^9.3.0"
-       }
-     },
-diff --git a/package.json b/package.json
-index a4284d841..90a0524f2 100644
---- a/package.json
-+++ b/package.json
-@@ -98,6 +98,9 @@
-       "src/test/**/*"
-     ]
-   },
-+  "overrides" : {
-+    "nan": "^2.22.0"
-+  },
-   "dependencies": {
-     "@electric-sql/pglite": "^0.2.0",
-     "@google-cloud/cloud-sql-connector": "^1.3.3",
diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index ce164a12789d..db2a4e57850e 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -8,30 +8,19 @@
   fetchpatch,
 }:
 let
-  version = "13.29.1";
+  version = "13.29.2";
   src = fetchFromGitHub {
     owner = "firebase";
     repo = "firebase-tools";
     tag = "v${version}";
-    hash = "sha256-j6luT+L/vN9qaGjjeMW+8QGuzjJxzbn0sMGDjhqoeZA=";
+    hash = "sha256-A/UHJC1BY2A/Zezdvq3W7Ra55TEwqTaYDI8VTwy7yrA=";
   };
 in
 buildNpmPackage {
   pname = "firebase-tools";
   inherit version src;
 
-  npmDepsHash = "sha256-lQmoemIxzy2biu80UTR2eA+KJBeXWPh0xZRs/1of0eo=";
-
-  patches = [
-    # Use modern version of `ajv` instead of the four year old default in 13.29.1
-    (fetchpatch {
-      name = "bump-ajv.patch";
-      url = "https://github.com/firebase/firebase-tools/commit/b684155d827e7d1e8390e22511c0e1b5c46812ef.patch";
-      hash = "sha256-yv2AknT85Eyurc1ZFbbF5S9Sj/VEaVnHXBcXI10OWpw=";
-    })
-    # Fix embedded nan version to support node 22
-    ./001-override-nan.patch
-  ];
+  npmDepsHash = "sha256-5ARfYHmWJFaO7pngWVDQ7R3PAopg4+2Q2kspBTpKclM=";
 
   postPatch = ''
     ln -s npm-shrinkwrap.json package-lock.json

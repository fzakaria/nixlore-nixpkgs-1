From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebase-tools: fixes for node 22
Date: Fri, 03 Jan 2025 23:43:17 +0000
Message-ID: <370752.patch.a88130c925c3@nixpkgs.nixlore.dev>
In-Reply-To: <370752@nixpkgs.nixlore.dev>
References: <370752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370752/commits/a88130c925c3fe135842b4b7de8cb696c8ee1605
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/firebase-tools/001-override-nan.patch  | 54 +++++++++++++++++++
 pkgs/by-name/fi/firebase-tools/package.nix    | 15 +++++-
 2 files changed, 67 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/fi/firebase-tools/001-override-nan.patch

diff --git a/pkgs/by-name/fi/firebase-tools/001-override-nan.patch b/pkgs/by-name/fi/firebase-tools/001-override-nan.patch
new file mode 100644
index 000000000000..5da013133fb1
--- /dev/null
+++ b/pkgs/by-name/fi/firebase-tools/001-override-nan.patch
@@ -0,0 +1,54 @@
+diff --git a/npm-shrinkwrap.json b/npm-shrinkwrap.json
+index da429c128..9c69ec8cb 100644
+--- a/npm-shrinkwrap.json
++++ b/npm-shrinkwrap.json
+@@ -14637,9 +14637,10 @@
+       }
+     },
+     "node_modules/nan": {
+-      "version": "2.17.0",
+-      "resolved": "https://registry.npmjs.org/nan/-/nan-2.17.0.tgz",
+-      "integrity": "sha512-2ZTgtl0nJsO0KQCjEpxcIr5D+Yv90plTitZt9JBfQvVJDS5seMl3FOvsh3+9CoYWXf/1l5OaZzzF6nDm4cagaQ==",
++      "version": "2.22.0",
++      "resolved": "https://registry.npmjs.org/nan/-/nan-2.22.0.tgz",
++      "integrity": "sha512-nbajikzWTMwsW+eSsNm3QwlOs7het9gGJU5dDZzRTQGk03vyBOauxgI4VakDzE0PtsGTmXPsXTbbjVhRwR5mpw==",
++      "license": "MIT",
+       "optional": true
+     },
+     "node_modules/nanoid": {
+@@ -31852,9 +31853,9 @@
+       }
+     },
+     "nan": {
+-      "version": "2.17.0",
+-      "resolved": "https://registry.npmjs.org/nan/-/nan-2.17.0.tgz",
+-      "integrity": "sha512-2ZTgtl0nJsO0KQCjEpxcIr5D+Yv90plTitZt9JBfQvVJDS5seMl3FOvsh3+9CoYWXf/1l5OaZzzF6nDm4cagaQ==",
++      "version": "2.22.0",
++      "resolved": "https://registry.npmjs.org/nan/-/nan-2.22.0.tgz",
++      "integrity": "sha512-nbajikzWTMwsW+eSsNm3QwlOs7het9gGJU5dDZzRTQGk03vyBOauxgI4VakDzE0PtsGTmXPsXTbbjVhRwR5mpw==",
+       "optional": true
+     },
+     "nanoid": {
+@@ -33672,7 +33673,7 @@
+       "optional": true,
+       "requires": {
+         "install-artifact-from-github": "^1.3.1",
+-        "nan": "^2.17.0",
++        "nan": "^2.22.0",
+         "node-gyp": "^9.3.0"
+       }
+     },
+diff --git a/package.json b/package.json
+index a4284d841..90a0524f2 100644
+--- a/package.json
++++ b/package.json
+@@ -98,6 +98,9 @@
+       "src/test/**/*"
+     ]
+   },
++  "overrides" : {
++    "nan": "^2.22.0"
++  },
+   "dependencies": {
+     "@electric-sql/pglite": "^0.2.0",
+     "@google-cloud/cloud-sql-connector": "^1.3.3",
diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index c76310cec6d3..3193cfb77260 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -5,8 +5,8 @@
   fetchFromGitHub,
   python3,
   xcbuild,
+  fetchpatch,
 }:
-
 let
   version = "13.29.1";
   src = fetchFromGitHub {
@@ -20,7 +20,18 @@ buildNpmPackage {
   pname = "firebase-tools";
   inherit version src;
 
-  npmDepsHash = "sha256-3+XeXK3VGIs4Foi9iW9Kho/Y0JsTQZ7p+582MPgdH1A=";
+  npmDepsHash = "sha256-lQmoemIxzy2biu80UTR2eA+KJBeXWPh0xZRs/1of0eo=";
+
+  patches = [
+    # Use modern version of `ajv` instead of the four year old default in 13.29.1
+    (fetchpatch {
+      name = "bump-ajv.patch";
+      url = "https://github.com/firebase/firebase-tools/commit/b684155d827e7d1e8390e22511c0e1b5c46812ef.patch";
+      hash = "sha256-yv2AknT85Eyurc1ZFbbF5S9Sj/VEaVnHXBcXI10OWpw=";
+    })
+    # Fix embedded nan version to support node 22
+    ./001-override-nan.patch
+  ];
 
   postPatch = ''
     ln -s npm-shrinkwrap.json package-lock.json

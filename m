From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebase-tools: 13.29.1 -> 13.29.3 Changelog: https://github.com/firebase/firebase-tools/releases/tag/v13.29.3 Diff: https://github.com/firebase/firebase-tools/compare/v13.29.1...v13.29.3
Date: Fri, 31 Jan 2025 07:19:47 +0000
Message-ID: <378216.patch.13352263fa01@nixpkgs.nixlore.dev>
In-Reply-To: <378216@nixpkgs.nixlore.dev>
References: <378216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378216/commits/13352263fa01a6287bf48824736297347d338220
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/firebase-tools/001-override-nan.patch  | 54 -------------------
 pkgs/by-name/fi/firebase-tools/package.nix    | 25 ++-------
 2 files changed, 5 insertions(+), 74 deletions(-)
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
index ce164a12789d..e4d8cebd1683 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -5,33 +5,18 @@
   fetchFromGitHub,
   python3,
   xcbuild,
-  fetchpatch,
 }:
-let
-  version = "13.29.1";
+buildNpmPackage rec {
+  pname = "firebase-tools";
+  version = "13.29.3";
   src = fetchFromGitHub {
     owner = "firebase";
     repo = "firebase-tools";
     tag = "v${version}";
-    hash = "sha256-j6luT+L/vN9qaGjjeMW+8QGuzjJxzbn0sMGDjhqoeZA=";
+    hash = "sha256-ZY4hbo84qdvBGOpGWKKWR3bHHTP2+Poa1od7FCy9uSE=";
   };
-in
-buildNpmPackage {
-  pname = "firebase-tools";
-  inherit version src;
-
-  npmDepsHash = "sha256-lQmoemIxzy2biu80UTR2eA+KJBeXWPh0xZRs/1of0eo=";
 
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
+  npmDepsHash = "sha256-UqrTyK5IOK4N6z1UfApqzGCHj0H1/FujWdgJPrQoNxQ=";
 
   postPatch = ''
     ln -s npm-shrinkwrap.json package-lock.json

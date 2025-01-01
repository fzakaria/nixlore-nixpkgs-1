From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebase-tools: patch dependencies for Node 22 compatibility
Date: Wed, 01 Jan 2025 16:51:02 +0000
Message-ID: <369998.patch.97f52b4bcb6b@nixpkgs.nixlore.dev>
In-Reply-To: <369998@nixpkgs.nixlore.dev>
References: <369998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369998/commits/97f52b4bcb6bec8bbf009c16428579b35e98855e
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/firebase-tools/node_22_nan.patch       | 31 +++++++++++++++++++
 pkgs/by-name/fi/firebase-tools/package.nix    |  7 ++++-
 2 files changed, 37 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fi/firebase-tools/node_22_nan.patch

diff --git a/pkgs/by-name/fi/firebase-tools/node_22_nan.patch b/pkgs/by-name/fi/firebase-tools/node_22_nan.patch
new file mode 100644
index 000000000000..14ea3ac5aa77
--- /dev/null
+++ b/pkgs/by-name/fi/firebase-tools/node_22_nan.patch
@@ -0,0 +1,31 @@
+diff --git a/npm-shrinkwrap.json b/npm-shrinkwrap.json
+index 81d46da..56787ef 100644
+--- a/npm-shrinkwrap.json
++++ b/npm-shrinkwrap.json
+@@ -14646,9 +14646,10 @@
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
+@@ -31921,9 +31922,9 @@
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
diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index c76310cec6d3..6b485609b6fb 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -20,7 +20,12 @@ buildNpmPackage {
   pname = "firebase-tools";
   inherit version src;
 
-  npmDepsHash = "sha256-3+XeXK3VGIs4Foi9iW9Kho/Y0JsTQZ7p+582MPgdH1A=";
+  npmDepsHash = "sha256-ZBeUb1syVWkEv/EmbiCm/ZnQC0yC7nnVvR5DwQ/qKFo=";
+
+  patches = [
+    # Upgrade `nan`, a transitive dependency of `firebase-tools`, to a version compatible with Node.js 22
+    ./node_22_nan.patch
+  ];
 
   postPatch = ''
     ln -s npm-shrinkwrap.json package-lock.json

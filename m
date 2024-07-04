From: "Eden790" <vazquezeden97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create npm-grunt.yml
Date: Thu, 04 Jul 2024 09:49:41 +0000
Message-ID: <324520.patch.12c9e20e87eb@nixpkgs.nixlore.dev>
In-Reply-To: <324520@nixpkgs.nixlore.dev>
References: <324520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324520/commits/12c9e20e87eb496d3b59558ffc9a59120f690430
X-GitHub-Login: Eden790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eden790
---
 .github/workflows/npm-grunt.yml | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 .github/workflows/npm-grunt.yml

diff --git a/.github/workflows/npm-grunt.yml b/.github/workflows/npm-grunt.yml
new file mode 100644
index 000000000000..56f34b521377
--- /dev/null
+++ b/.github/workflows/npm-grunt.yml
@@ -0,0 +1,28 @@
+name: NodeJS with Grunt
+eden790
+on:
+  push:
+    branches: [ "master" ]
+  pull_request:
+    branches: [ "master" ]
+
+jobs:
+  build:
+    runs-on: ubuntu-latest
+
+    strategy:
+      matrix:
+        node-version: [14.x, 16.x, 18.x]
+
+    steps:
+    - uses: actions/checkout@v4
+
+    - name: Use Node.js ${{ matrix.node-version }}
+      uses: actions/setup-node@v3
+      with:
+        node-version: ${{ matrix.node-version }}
+
+    - name: Build
+      run: |
+        npm install
+        grunt

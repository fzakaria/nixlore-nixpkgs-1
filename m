From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] purescm: avoid `lib.fileset`
Date: Wed, 01 Jan 2025 15:17:26 +0000
Message-ID: <369977.patch.966e96ba53fe@nixpkgs.nixlore.dev>
In-Reply-To: <369977@nixpkgs.nixlore.dev>
References: <369977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369977/commits/966e96ba53fe185c4daab5c3d41a7da381830e43
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34a6c331e79081db4d133fc6692105552bbeb52b)
---
 pkgs/by-name/pu/purescm/.gitignore            |  1 -
 pkgs/by-name/pu/purescm/README.rst            |  4 ++--
 pkgs/by-name/pu/purescm/manifests/.gitignore  |  1 +
 .../pu/purescm/manifests/package-lock.json    | 20 +++++++++++++++++++
 .../by-name/pu/purescm/manifests/package.json |  5 +++++
 pkgs/by-name/pu/purescm/package-lock.json     | 20 -------------------
 pkgs/by-name/pu/purescm/package.json          |  5 -----
 pkgs/by-name/pu/purescm/package.nix           | 19 +++---------------
 8 files changed, 31 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/pu/purescm/.gitignore
 create mode 100644 pkgs/by-name/pu/purescm/manifests/.gitignore
 create mode 100644 pkgs/by-name/pu/purescm/manifests/package-lock.json
 create mode 100644 pkgs/by-name/pu/purescm/manifests/package.json
 delete mode 100644 pkgs/by-name/pu/purescm/package-lock.json
 delete mode 100644 pkgs/by-name/pu/purescm/package.json

diff --git a/pkgs/by-name/pu/purescm/.gitignore b/pkgs/by-name/pu/purescm/.gitignore
deleted file mode 100644
index c2658d7d1b31..000000000000
--- a/pkgs/by-name/pu/purescm/.gitignore
+++ /dev/null
@@ -1 +0,0 @@
-node_modules/
diff --git a/pkgs/by-name/pu/purescm/README.rst b/pkgs/by-name/pu/purescm/README.rst
index 635d4b46d811..ff34f3913009 100644
--- a/pkgs/by-name/pu/purescm/README.rst
+++ b/pkgs/by-name/pu/purescm/README.rst
@@ -14,6 +14,6 @@ Suggested additional ``buildInputs``
 To update this package
 ======================
 
-#. Bump the ``./package.json`` version pin
-#. Run ``nix-shell -p nodejs --command "npm i --package-lock-only"``
+#. Bump the ``./manifests/package.json`` version pin
+#. Run ``(cd manifests && nix-shell -p nodejs --command "npm i --package-lock-only")``
 #. Update ``npmDeps.hash`` in the ``package.nix``
diff --git a/pkgs/by-name/pu/purescm/manifests/.gitignore b/pkgs/by-name/pu/purescm/manifests/.gitignore
new file mode 100644
index 000000000000..c2658d7d1b31
--- /dev/null
+++ b/pkgs/by-name/pu/purescm/manifests/.gitignore
@@ -0,0 +1 @@
+node_modules/
diff --git a/pkgs/by-name/pu/purescm/manifests/package-lock.json b/pkgs/by-name/pu/purescm/manifests/package-lock.json
new file mode 100644
index 000000000000..979e42ae62fd
--- /dev/null
+++ b/pkgs/by-name/pu/purescm/manifests/package-lock.json
@@ -0,0 +1,20 @@
+{
+  "name": "purescm",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "dependencies": {
+        "purescm": "1.8.2"
+      }
+    },
+    "node_modules/purescm": {
+      "version": "1.8.2",
+      "resolved": "https://registry.npmjs.org/purescm/-/purescm-1.8.2.tgz",
+      "integrity": "sha512-r+iaiRagOO2rHxGIke391l+pMlpE85vOVpQA32pdftJTdKeUVGIYy0UAs1nOkQSNxdHMXsNIkrskAwOSiyX3PA==",
+      "bin": {
+        "purescm": "index.js"
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/pu/purescm/manifests/package.json b/pkgs/by-name/pu/purescm/manifests/package.json
new file mode 100644
index 000000000000..96b51c2d5e1d
--- /dev/null
+++ b/pkgs/by-name/pu/purescm/manifests/package.json
@@ -0,0 +1,5 @@
+{
+  "dependencies": {
+    "purescm": "1.8.2"
+  }
+}
diff --git a/pkgs/by-name/pu/purescm/package-lock.json b/pkgs/by-name/pu/purescm/package-lock.json
deleted file mode 100644
index 979e42ae62fd..000000000000
--- a/pkgs/by-name/pu/purescm/package-lock.json
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  "name": "purescm",
-  "lockfileVersion": 3,
-  "requires": true,
-  "packages": {
-    "": {
-      "dependencies": {
-        "purescm": "1.8.2"
-      }
-    },
-    "node_modules/purescm": {
-      "version": "1.8.2",
-      "resolved": "https://registry.npmjs.org/purescm/-/purescm-1.8.2.tgz",
-      "integrity": "sha512-r+iaiRagOO2rHxGIke391l+pMlpE85vOVpQA32pdftJTdKeUVGIYy0UAs1nOkQSNxdHMXsNIkrskAwOSiyX3PA==",
-      "bin": {
-        "purescm": "index.js"
-      }
-    }
-  }
-}
diff --git a/pkgs/by-name/pu/purescm/package.json b/pkgs/by-name/pu/purescm/package.json
deleted file mode 100644
index 96b51c2d5e1d..000000000000
--- a/pkgs/by-name/pu/purescm/package.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "dependencies": {
-    "purescm": "1.8.2"
-  }
-}
diff --git a/pkgs/by-name/pu/purescm/package.nix b/pkgs/by-name/pu/purescm/package.nix
index faee196e3eb9..9dd16d489a0c 100644
--- a/pkgs/by-name/pu/purescm/package.nix
+++ b/pkgs/by-name/pu/purescm/package.nix
@@ -8,7 +8,7 @@
 let
   inherit (lib) fileset;
 
-  packageLock = builtins.fromJSON (builtins.readFile ./package-lock.json);
+  packageLock = builtins.fromJSON (builtins.readFile ./manifests/package-lock.json);
 
   pname = "purescm";
   version = packageLock.packages."node_modules/${pname}".version;
@@ -16,24 +16,11 @@ let
   package = buildNpmPackage {
     inherit pname version;
 
-    src = fileset.toSource {
-      root = ./.;
-      fileset = fileset.unions [
-        ./package.json
-        ./package-lock.json
-        ./.gitignore
-      ];
-    };
+    src = ./manifests;
     dontNpmBuild = true;
 
     npmDeps = fetchNpmDeps {
-      src = fileset.toSource {
-        root = ./.;
-        fileset = fileset.unions [
-          ./package-lock.json
-          ./package.json
-        ];
-      };
+      src = ./manifests;
       hash = "sha256-ljeFcLvIET77Q0OR6O5Ok1fGnaxaKaoywpcy2aHq/6o=";
     };
 

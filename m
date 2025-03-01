From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cutensor: 2.0.2.4 -> 2.1.0.9
Date: Sat, 01 Mar 2025 17:50:56 +0000
Message-ID: <386158.patch.8c3455422640@nixpkgs.nixlore.dev>
In-Reply-To: <386158@nixpkgs.nixlore.dev>
References: <386158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386158/commits/8c3455422640eead447477425324e84b7a9348e5
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cutensor/extension.nix       |  1 +
 .../cutensor/manifests/feature_2.1.0.json     | 34 +++++++++++++++++++
 .../cutensor/manifests/redistrib_2.1.0.json   | 29 ++++++++++++++++
 3 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/feature_2.1.0.json
 create mode 100644 pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.1.0.json

diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
index 94f4404c5b55..e1abcd706c6a 100644
--- a/pkgs/development/cuda-modules/cutensor/extension.nix
+++ b/pkgs/development/cuda-modules/cutensor/extension.nix
@@ -41,6 +41,7 @@ let
     "1.6.2"
     "1.7.0"
     "2.0.2"
+    "2.1.0"
   ];
 
   # Manifests :: { redistrib, feature }
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_2.1.0.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_2.1.0.json
new file mode 100644
index 000000000000..4d6a398605a1
--- /dev/null
+++ b/pkgs/development/cuda-modules/cutensor/manifests/feature_2.1.0.json
@@ -0,0 +1,34 @@
+{
+  "libcutensor": {
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.1.0.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.1.0.json
new file mode 100644
index 000000000000..cf0ce0aa4b9a
--- /dev/null
+++ b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.1.0.json
@@ -0,0 +1,29 @@
+{
+    "release_date": "2025-01-27",
+    "release_label": "2.1.0",
+    "release_product": "cutensor",
+    "libcutensor": {
+        "name": "NVIDIA cuTENSOR",
+        "license": "cuTensor",
+        "license_path": "libcutensor/LICENSE.txt",
+        "version": "2.1.0.9",
+        "linux-x86_64": {
+            "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-2.1.0.9-archive.tar.xz",
+            "sha256": "ee59fcb4e8d59fc0d8cebf5f7f23bf2a196a76e6bcdcaa621aedbdcabd20a759",
+            "md5": "ed15120c512dfb3e32b49103850bb9dd",
+            "size": "814871140"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-2.1.0.9-archive.tar.xz",
+            "sha256": "cef7819c4ecf3120d4f99b08463b8db1a8591be25147d1688371024885b1d2f0",
+            "md5": "fec00a1a825a05c0166eda6625dc587d",
+            "size": "782008004"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-2.1.0.9-archive.zip",
+            "sha256": "ed835ba7fd617000f77e1dff87403d123edf540bd99339e3da2eaab9d32a4040",
+            "md5": "9efcbc0c9c372b0e71e11d4487aa5ffa",
+            "size": "1514752712"
+        }
+    }
+}

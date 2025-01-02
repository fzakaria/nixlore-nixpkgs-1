From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zfs-replicate: move to by-name
Date: Thu, 02 Jan 2025 13:47:38 +0000
Message-ID: <370241.patch.ef8fab1b2c8c@nixpkgs.nixlore.dev>
In-Reply-To: <370241@nixpkgs.nixlore.dev>
References: <370241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370241/commits/ef8fab1b2c8cc6220c368e47bb28ca373efcc59f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfs-replicate/package.nix   | 41 ++++++++++++++++++
 pkgs/tools/backup/zfs-replicate/default.nix | 47 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 41 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/zf/zfs-replicate/package.nix
 delete mode 100644 pkgs/tools/backup/zfs-replicate/default.nix

diff --git a/pkgs/by-name/zf/zfs-replicate/package.nix b/pkgs/by-name/zf/zfs-replicate/package.nix
new file mode 100644
index 000000000000..9accd9234462
--- /dev/null
+++ b/pkgs/by-name/zf/zfs-replicate/package.nix
@@ -0,0 +1,41 @@
+{
+  python3Packages,
+  fetchPypi,
+  lib,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "zfs_replicate";
+  version = "4.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9WD2IW7GRxMF7hOa8HTI/+cuOjVaYMT4OnrYU/xFgME=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    poetry-core
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    hypothesis
+    pytest-cov-stub
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    stringcase
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/alunduil/zfs-replicate";
+    description = "ZFS Snapshot Replication";
+    mainProgram = "zfs-replicate";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ alunduil ];
+  };
+}
diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
deleted file mode 100644
index 37781400c15b..000000000000
--- a/pkgs/tools/backup/zfs-replicate/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  buildPythonApplication,
-  click,
-  fetchPypi,
-  hypothesis,
-  lib,
-  poetry-core,
-  pytest-cov-stub,
-  pytestCheckHook,
-  stringcase,
-}:
-
-buildPythonApplication rec {
-  pname = "zfs_replicate";
-  version = "4.0.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9WD2IW7GRxMF7hOa8HTI/+cuOjVaYMT4OnrYU/xFgME=";
-  };
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    hypothesis
-    pytest-cov-stub
-  ];
-
-  propagatedBuildInputs = [
-    click
-    stringcase
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/alunduil/zfs-replicate";
-    description = "ZFS Snapshot Replication";
-    mainProgram = "zfs-replicate";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ alunduil ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faf644bc957b..fef19d6a26ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18571,8 +18571,6 @@ with pkgs;
 
   wfuzz = with python3Packages; toPythonApplication wfuzz;
 
-  zfs-replicate = python3Packages.callPackage ../tools/backup/zfs-replicate { };
-
   kodelife = callPackage ../applications/graphics/kodelife {
     inherit (gst_all_1) gstreamer gst-plugins-base;
   };

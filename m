From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.snakemake-storage-plugin-fs: init at 1.0.6
Date: Thu, 05 Sep 2024 23:37:59 +0000
Message-ID: <339931.patch.5f021139808b@nixpkgs.nixlore.dev>
In-Reply-To: <339931@nixpkgs.nixlore.dev>
References: <339931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339931/commits/5f021139808bc033574d16202c9a0dfdc09d4beb
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snakemake-storage-plugin-fs/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix

diff --git a/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix b/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix
new file mode 100644
index 000000000000..64c6d4b421d2
--- /dev/null
+++ b/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  snakemake,
+  snakemake-interface-storage-plugins,
+  snakemake-interface-common,
+  sysrsync,
+}:
+
+buildPythonPackage rec {
+  pname = "snakemake-storage-plugin-fs";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "snakemake";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9A2W+V0d9K1Ei4WXqIZfIcOYsWgpGVP7P/ANy8jOGu0=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    snakemake-interface-storage-plugins
+    snakemake-interface-common
+    sysrsync
+  ];
+
+  # The current tests are not worth dealing with cyclic dependency on snakemake
+  doCheck = false;
+
+  # Use nothing due to a cyclic dependency on snakemake
+  pythonImportsCheck = [ ];
+
+  meta = with lib; {
+    description = "A Snakemake storage plugin that reads and writes from a locally mounted filesystem using rsync";
+    homepage = "https://github.com/snakemake/snakemake-storage-plugin-fs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 351ea1f87167..74f812848b2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14352,6 +14352,8 @@ self: super: with self; {
 
   snakemake-interface-storage-plugins = callPackage ../development/python-modules/snakemake-interface-storage-plugins { };
 
+  snakemake-storage-plugin-fs = callPackage ../development/python-modules/snakemake-storage-plugin-fs { };
+
   snakemake-storage-plugin-s3 = callPackage ../development/python-modules/snakemake-storage-plugin-s3 { };
 
   snakemake-storage-plugin-xrootd = callPackage ../development/python-modules/snakemake-storage-plugin-xrootd { };

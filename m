From: "pavankumar" <katakampavan.btech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.harlequin-mysql: init at 0.3.0
Date: Sat, 25 Jan 2025 07:36:09 +0000
Message-ID: <376602.patch.3e054b27dc35@nixpkgs.nixlore.dev>
In-Reply-To: <376602@nixpkgs.nixlore.dev>
References: <376602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376602/commits/3e054b27dc356b2fc5aa5ed0e6a31518e4c84b38
X-GitHub-Login: knvpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../harlequin-mysql/default.nix               | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/harlequin-mysql/default.nix

diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
new file mode 100644
index 000000000000..2e1ce6dbd9fb
--- /dev/null
+++ b/pkgs/development/python-modules/harlequin-mysql/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  mysql-connector,
+}:
+
+buildPythonPackage rec {
+  pname = "harlequin-mysql";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "harlequin_mysql";
+    inherit version;
+    hash = "sha256-Ru9CxbZYVo9TQO5TwkHLEzPz4EkUgHwfg3Qeg1F4eLM=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    mysql-connector
+  ];
+
+  # To prevent circular dependency
+  # as harlequin-postgres requires harlequin which requires harlequin-postgres
+  doCheck = false;
+  pythonRemoveDeps = [
+    "harlequin"
+  ];
+
+  meta = {
+    description = "Harlequin adapter for MySQL";
+    homepage = "https://pypi.org/project/harlequin-mysql/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ knvpk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9381870a0cd..9483e2cbcba0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5604,6 +5604,8 @@ self: super: with self; {
 
   harlequin-bigquery = callPackage ../development/python-modules/harlequin-bigquery { };
 
+  harlequin-mysql = callPackage ../development/python-modules/harlequin-mysql { };
+
   harlequin-postgres = callPackage ../development/python-modules/harlequin-postgres { };
 
   hass-client = callPackage ../development/python-modules/hass-client { };

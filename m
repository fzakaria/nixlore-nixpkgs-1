From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.basemap-data-hires: init at 1.4.1
Date: Sun, 20 Oct 2024 08:42:12 +0000
Message-ID: <349973.patch.e29134d8f6a5@nixpkgs.nixlore.dev>
In-Reply-To: <349973@nixpkgs.nixlore.dev>
References: <349973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349973/commits/e29134d8f6a5f9ff2e4264e42b12abd64d38baeb
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../basemap-data-hires/default.nix            | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/basemap-data-hires/default.nix

diff --git a/pkgs/development/python-modules/basemap-data-hires/default.nix b/pkgs/development/python-modules/basemap-data-hires/default.nix
new file mode 100644
index 000000000000..44d352a8822a
--- /dev/null
+++ b/pkgs/development/python-modules/basemap-data-hires/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  basemap,
+}:
+
+buildPythonPackage rec {
+  pname = "basemap-data-hires";
+  pyproject = true;
+  inherit (basemap) version src;
+
+  sourceRoot = "${src.name}/packages/basemap_data_hires";
+
+  build-system = [
+    setuptools
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "mpl_toolkits.basemap_data" ];
+
+  meta = {
+    homepage = "https://matplotlib.org/basemap/";
+    description = "High-resolution data assets for matplotlib basemap";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b4ce7eebdcc..922786dff255 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1476,6 +1476,8 @@ self: super: with self; {
 
   basemap-data = callPackage ../development/python-modules/basemap-data { };
 
+  basemap-data-hires = callPackage ../development/python-modules/basemap-data-hires { };
+
   bases = callPackage ../development/python-modules/bases { };
 
   bash-kernel = callPackage ../development/python-modules/bash-kernel { };

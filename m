From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pan-os-python: init at 1.12.3
Date: Tue, 17 Jun 2025 14:55:07 +0000
Message-ID: <417566.patch.497dd0f8252d@nixpkgs.nixlore.dev>
In-Reply-To: <417566@nixpkgs.nixlore.dev>
References: <417566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417566/commits/497dd0f8252d9e101e8653c21aab14a1854e06ea
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pan-os-python/default.nix  | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pan-os-python/default.nix

diff --git a/pkgs/development/python-modules/pan-os-python/default.nix b/pkgs/development/python-modules/pan-os-python/default.nix
new file mode 100644
index 000000000000..e4f79008a8d8
--- /dev/null
+++ b/pkgs/development/python-modules/pan-os-python/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  packaging,
+  pan-python,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "pan-os-python";
+  version = "1.12.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pan_os_python";
+    inherit version;
+    hash = "sha256-b3jHu//GX031UbApDzYjCUXpI5MOdHwk9mXVymsFttk=";
+  };
+
+  postPatch = ''
+    # Modernize project definition
+    substituteInPlace pyproject.toml \
+      --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api' \
+      --replace-fail 'poetry>=0.12' 'poetry-core' \
+      --replace-fail 'pan-python = "^0.17.0"' 'pan-python = "^0.25.0"'
+    substituteInPlace panos/__init__.py \
+      --replace-fail "from distutils.version import LooseVersion" "from packaging.version import Version as LooseVersion"
+  '';
+
+  dependencies = [
+    packaging
+    pan-python
+  ];
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "panos" ];
+
+  meta = {
+    description = "Palo Alto Networks PAN-OS SDK for Python";
+    homepage = "https://github.com/PaloAltoNetworks/pan-os-python";
+    changelog = "https://github.com/PaloAltoNetworks/pan-os-python/releases/tag/v${version}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6b8fdc0ed87..a8181d5743fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11260,6 +11260,8 @@ self: super: with self; {
 
   pamqp = callPackage ../development/python-modules/pamqp { };
 
+  pan-os-python = callPackage ../development/python-modules/pan-os-python { };
+
   pan-python = callPackage ../development/python-modules/pan-python { };
 
   panacotta = callPackage ../development/python-modules/panacotta { };

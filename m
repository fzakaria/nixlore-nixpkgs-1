From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rio-stac: init at 0.10.1
Date: Sat, 22 Mar 2025 10:21:58 +0000
Message-ID: <392056.patch.f0f30014d7fb@nixpkgs.nixlore.dev>
In-Reply-To: <392056@nixpkgs.nixlore.dev>
References: <392056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392056/commits/f0f30014d7fbba0f53f7288e55e987ae2d868c9a
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rio-stac/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/rio-stac/default.nix

diff --git a/pkgs/development/python-modules/rio-stac/default.nix b/pkgs/development/python-modules/rio-stac/default.nix
new file mode 100644
index 000000000000..7d5590a3eb33
--- /dev/null
+++ b/pkgs/development/python-modules/rio-stac/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build system
+  flit,
+
+  # dependencies
+  pystac,
+  rasterio,
+
+  # test
+  jsonschema,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "rio-stac";
+  version = "0.10.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "developmentseed";
+    repo = "rio-stac";
+    tag = version;
+    hash = "sha256-sK03AWDwsUanxl756z/MrroF3cm7hV3dpPhVQ/1cs3E=";
+  };
+
+  build-system = [ flit ];
+
+  dependencies = [
+    pystac
+    rasterio
+  ];
+
+  nativeCheckInputs = [
+    jsonschema
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "rio_stac" ];
+
+  disabledTests = [
+    # urllib url open error
+    "test_create_item"
+  ];
+
+  # the build should should also generate a program for cli, but nothing is installed in $out/bin
+  # related comment: https://github.com/NixOS/nixpkgs/pull/392056#issuecomment-2751934248
+  meta = {
+    description = "Create STAC Items from raster datasets";
+    homepage = "https://github.com/developmentseed/rio-stac";
+    changelog = "https://github.com/developmentseed/rio-stac/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d42500f8352e..dad39ce3045b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15631,6 +15631,8 @@ self: super: with self; {
 
   ring-doorbell = callPackage ../development/python-modules/ring-doorbell { };
 
+  rio-stac = callPackage ../development/python-modules/rio-stac { };
+
   rio-tiler = callPackage ../development/python-modules/rio-tiler { };
 
   rioxarray = callPackage ../development/python-modules/rioxarray { };

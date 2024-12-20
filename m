From: "Bruno Bzeznik" <Bruno.Bzeznik@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.xinterp: init at 0.1.2
Date: Fri, 20 Dec 2024 11:54:03 +0000
Message-ID: <366785.patch.304ba1a6aca7@nixpkgs.nixlore.dev>
In-Reply-To: <366785@nixpkgs.nixlore.dev>
References: <366785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366785/commits/304ba1a6aca7222afa8e8c85ee8bedb714646785
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xinterp/default.nix        | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/xinterp/default.nix

diff --git a/pkgs/development/python-modules/xinterp/default.nix b/pkgs/development/python-modules/xinterp/default.nix
new file mode 100644
index 000000000000..a7e295d619bd
--- /dev/null
+++ b/pkgs/development/python-modules/xinterp/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cargo,
+  rustPlatform,
+  rustc,
+  numpy,
+  black,
+  isort,
+  pytest,
+  pythonAtLeast,
+}:
+
+buildPythonPackage rec {
+  pname = "xinterp";
+  version = "0.1.2";
+  pyproject = true;
+
+  disabled = pythonAtLeast "3.13";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ZtX2NDVaoXg9p3h7g1bgMmuQlfetML/SUicIXDk4NAw=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-kUPmHvEQ8hyt/04k7GBrYEB5M//PlgE0iFhDCCgmwQo=";
+  };
+
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  optional-dependencies = {
+    dev = [
+      black
+      isort
+      pytest
+    ];
+  };
+
+  pythonImportsCheck = [
+    "xinterp"
+  ];
+
+  meta = {
+    description = "Index to value mapping both in a forward and backward way";
+    homepage = "https://pypi.org/project/xinterp";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ bzizou ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 481a660c4f47..b01d02c31370 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18185,6 +18185,8 @@ self: super: with self; {
 
   xiaomi-ble = callPackage ../development/python-modules/xiaomi-ble { };
 
+  xinterp = callPackage ../development/python-modules/xinterp { };
+
   xkbcommon = callPackage ../development/python-modules/xkbcommon { };
 
   xkcdpass = callPackage ../development/python-modules/xkcdpass { };

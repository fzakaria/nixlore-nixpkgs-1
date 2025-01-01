From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.scikits-odes-core: init at 3.1.0
Date: Wed, 01 Jan 2025 03:45:11 +0000
Message-ID: <369846.patch.7b04cae6c625@nixpkgs.nixlore.dev>
In-Reply-To: <369846@nixpkgs.nixlore.dev>
References: <369846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369846/commits/7b04cae6c62506ad680279042dbde534f4394ae2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scikits-odes-core/default.nix             | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikits-odes-core/default.nix

diff --git a/pkgs/development/python-modules/scikits-odes-core/default.nix b/pkgs/development/python-modules/scikits-odes-core/default.nix
new file mode 100644
index 000000000000..2ad7ba3ff35e
--- /dev/null
+++ b/pkgs/development/python-modules/scikits-odes-core/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "scikits-odes-core";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bmcage";
+    repo = "odes";
+    tag = "v${version}";
+    hash = "sha256-wOdqRzj45piT9P+qA0xXBCnOZ9Xh+Waej2t51mDcilc=";
+  };
+
+  sourceRoot = "${src.name}/packages/scikits-odes-core";
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "scikits_odes_core" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "Core support module for scikits-odes";
+    homepage = "https://github.com/bmcage/odes/blob/master/packages/scikits-odes-core";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ idontgetoutmuch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index acc79f773b74..a227ec80a193 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14456,6 +14456,8 @@ self: super: with self; {
 
   scikits-odes = callPackage ../development/python-modules/scikits-odes { };
 
+  scikits-odes-core = callPackage ../development/python-modules/scikits-odes-core { };
+
   scikit-tda = callPackage ../development/python-modules/scikit-tda { };
 
   scipy = callPackage ../development/python-modules/scipy { };

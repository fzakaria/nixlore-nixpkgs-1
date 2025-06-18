From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-six: init at 1.17.0.20250515
Date: Wed, 18 Jun 2025 14:50:03 +0000
Message-ID: <417881.patch.d6afa5b5bd70@nixpkgs.nixlore.dev>
In-Reply-To: <417881@nixpkgs.nixlore.dev>
References: <417881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417881/commits/d6afa5b5bd7030ba7c0b7b5e19837b2dc851fe85
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-six/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-six/default.nix

diff --git a/pkgs/development/python-modules/types-six/default.nix b/pkgs/development/python-modules/types-six/default.nix
new file mode 100644
index 000000000000..73d44b31cfb5
--- /dev/null
+++ b/pkgs/development/python-modules/types-six/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "types-six";
+  version = "1.17.0.20250515";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types_six";
+    inherit version;
+    hash = "sha256-9PfwOYy3kwTog5czbmQrFelvvqz1uW12Jdo2awadLRg=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "six-stubs"
+  ];
+
+  meta = {
+    description = "Typing stubs for six";
+    homepage = "https://github.com/python/typeshed";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ YorikSar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95f3fe42791a..e7f46d8deddd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18605,6 +18605,8 @@ self: super: with self; {
 
   types-setuptools = callPackage ../development/python-modules/types-setuptools { };
 
+  types-six = callPackage ../development/python-modules/types-six { };
+
   types-tabulate = callPackage ../development/python-modules/types-tabulate { };
 
   types-toml = callPackage ../development/python-modules/types-toml { };

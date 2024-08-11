From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.prayer-times-calculator-offline: init at 1.0.3
Date: Sun, 11 Aug 2024 17:54:34 +0000
Message-ID: <333957.patch.5822a52f8720@nixpkgs.nixlore.dev>
In-Reply-To: <333957@nixpkgs.nixlore.dev>
References: <333957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333957/commits/5822a52f8720e8599ae5a78b97c36e40e4a68d5b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/prayer-times-calculator-offline/default.nix

diff --git a/pkgs/development/python-modules/prayer-times-calculator-offline/default.nix b/pkgs/development/python-modules/prayer-times-calculator-offline/default.nix
new file mode 100644
index 000000000000..976620c5dc5d
--- /dev/null
+++ b/pkgs/development/python-modules/prayer-times-calculator-offline/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "prayer-times-calculator-offline";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "prayer_times_calculator_offline";
+    inherit version;
+    hash = "sha256-vmy1hYZXuDvdjjBN5YivzP+lcwfE86Z9toBzj+kyj14=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "prayer_times_calculator_offline" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Prayer Times Calculator - Offline";
+    homepage = "https://github.com/cpfair/prayer-times-calculator-offline";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf49725db571..e6f6c1413e27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10720,6 +10720,8 @@ self: super: with self; {
 
   prayer-times-calculator = callPackage ../development/python-modules/prayer-times-calculator { };
 
+  prayer-times-calculator-offline = callPackage ../development/python-modules/prayer-times-calculator-offline { };
+
   precis-i18n = callPackage ../development/python-modules/precis-i18n { };
 
   prefixed = callPackage ../development/python-modules/prefixed { };

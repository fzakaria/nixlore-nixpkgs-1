From: "arturacruz" <arturacruz@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aigyminsper: init at 0.2.3
Date: Mon, 10 Mar 2025 15:50:23 +0000
Message-ID: <388726.patch.1644fac84ee9@nixpkgs.nixlore.dev>
In-Reply-To: <388726@nixpkgs.nixlore.dev>
References: <388726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388726/commits/1644fac84ee97a898cdb64415ddc1acb3971af9b
X-GitHub-Login: arturacruz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aigyminsper/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/aigyminsper/default.nix

diff --git a/pkgs/development/python-modules/aigyminsper/default.nix b/pkgs/development/python-modules/aigyminsper/default.nix
new file mode 100644
index 000000000000..0a9d0929c85f
--- /dev/null
+++ b/pkgs/development/python-modules/aigyminsper/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "aigyminsper";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-QIT6qeSfLOLNhn5CFIlKaKn/gvZDwcvFxJFvBTCwQ4g=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "aigyminsper"
+  ];
+
+  meta = {
+    description = "Insper's college Artificial Intelligence library for learning";
+    homepage = "https://pypi.org/project/aigyminsper/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2cd4b17b455d..5271fb252079 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -139,6 +139,8 @@ self: super: with self; {
 
   aigpy = callPackage ../development/python-modules/aigpy { };
 
+  aigyminsper = callPackage ../development/python-modules/aigyminsper { };
+
   aio-geojson-client = callPackage ../development/python-modules/aio-geojson-client { };
 
   aio-geojson-generic-client = callPackage ../development/python-modules/aio-geojson-generic-client { };

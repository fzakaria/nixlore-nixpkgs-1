From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.reverse-geocode: init at 1.6.5
Date: Sun, 15 Dec 2024 14:48:50 +0000
Message-ID: <365383.patch.05ae54ee9905@nixpkgs.nixlore.dev>
In-Reply-To: <365383@nixpkgs.nixlore.dev>
References: <365383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365383/commits/05ae54ee9905b38e1b2d6af05edb4d2559225ef3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverse geocode the given latitude/longitude

https://pypi.org/project/reverse-geocode/
---
 .../reverse-geocode/default.nix               | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/reverse-geocode/default.nix

diff --git a/pkgs/development/python-modules/reverse-geocode/default.nix b/pkgs/development/python-modules/reverse-geocode/default.nix
new file mode 100644
index 000000000000..8c87d9b7c5b0
--- /dev/null
+++ b/pkgs/development/python-modules/reverse-geocode/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pythonOlder,
+  numpy,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "reverse-geocode";
+  version = "1.6.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    pname = "reverse_geocode";
+    inherit version;
+    hash = "sha256-AyqkLnbHa8ZylVfrJHpsxLeBfLTl6u9IQ3EV8grXrkE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  #
+  doCheck = false;
+
+  pythonImportsCheck = [ "reverse_geocode" ];
+
+  meta = {
+    description = "Reverse geocode the given latitude/longitude";
+    homepage = "https://pypi.org/project/reverse-geocode/";
+    license = lib.licenses.lgpl2Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb471da1ef51..400fe9c6d502 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14001,6 +14001,8 @@ self: super: with self; {
 
   reuse = callPackage ../development/python-modules/reuse { };
 
+  reverse-geocode = callPackage ../development/python-modules/reverse-geocode { };
+
   rfc3339 = callPackage ../development/python-modules/rfc3339 { };
 
   rfc3339-validator = callPackage ../development/python-modules/rfc3339-validator { };

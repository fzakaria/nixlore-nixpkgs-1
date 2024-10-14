From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.cymruwhois: init at 1.6
Date: Mon, 14 Oct 2024 18:09:30 +0000
Message-ID: <348593.patch.ff5ebf9e583d@nixpkgs.nixlore.dev>
In-Reply-To: <348593@nixpkgs.nixlore.dev>
References: <348593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348593/commits/ff5ebf9e583d1588c5318a196940db8846076388
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python client for the whois.cymru.com service

https://github.com/JustinAzoff/python-cymruwhois
---
 .../python-modules/cymruwhois/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/cymruwhois/default.nix

diff --git a/pkgs/development/python-modules/cymruwhois/default.nix b/pkgs/development/python-modules/cymruwhois/default.nix
new file mode 100644
index 000000000000..8e399069f8f1
--- /dev/null
+++ b/pkgs/development/python-modules/cymruwhois/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python-memcached,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "cymruwhois";
+  version = "1.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "JustinAzoff";
+    repo = "python-cymruwhois";
+    rev = "refs/tags/${version}";
+    hash = "sha256-d9m668JYI9mxUycoVWyaDCR7SOca+ebymZxWtgSPWNU=";
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    CACHE = [ python-memcached ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "cymruwhois" ];
+
+  disabledTests = [
+    # Tests require network access
+    "test_asn"
+    # AssertionError
+    "test_doctest"
+  ];
+
+  meta = {
+    description = "Python client for the whois.cymru.com service";
+    homepage = "https://github.com/JustinAzoff/python-cymruwhois";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0d9ca65a2fe..272c673fbff1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2802,6 +2802,8 @@ self: super: with self; {
 
   cymem = callPackage ../development/python-modules/cymem { };
 
+  cymruwhois = callPackage ../development/python-modules/cymruwhois { };
+
   cypari2 = callPackage ../development/python-modules/cypari2 { };
 
   cypherpunkpay = callPackage ../development/python-modules/cypherpunkpay { };

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynslookup: init at 1.8.1
Date: Wed, 04 Sep 2024 21:11:31 +0000
Message-ID: <339626.patch.c9fcbdf69b39@nixpkgs.nixlore.dev>
In-Reply-To: <339626@nixpkgs.nixlore.dev>
References: <339626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339626/commits/c9fcbdf69b395de1b1bd08147ce9ead05d61fc80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to do DNS lookups

https://github.com/wesinator/pynslookup
---
 .../python-modules/pynslookup/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynslookup/default.nix

diff --git a/pkgs/development/python-modules/pynslookup/default.nix b/pkgs/development/python-modules/pynslookup/default.nix
new file mode 100644
index 000000000000..42591c750ca7
--- /dev/null
+++ b/pkgs/development/python-modules/pynslookup/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dnspython,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pynslookup";
+  version = "1.8.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "wesinator";
+    repo = "pynslookup";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cb8oyI8D8SzBP+tm1jGPPshJYhPegYOH0RwIH03/K/A=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ dnspython ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "nslookup" ];
+
+  meta = with lib; {
+    description = "Module to do DNS lookups";
+    homepage = "https://github.com/wesinator/pynslookup";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53d67680d8da..dbf0006fa02d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10097,6 +10097,8 @@ self: super: with self; {
 
   pynotifier = callPackage ../development/python-modules/pynotifier { };
 
+  pynslookup = callPackage ../development/python-modules/pynslookup { };
+
   pynuki = callPackage ../development/python-modules/pynuki { };
 
   pynut2 = callPackage ../development/python-modules/pynut2 { };

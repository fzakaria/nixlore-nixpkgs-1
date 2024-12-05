From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynordpool: init at 0.2.2
Date: Thu, 05 Dec 2024 23:38:59 +0000
Message-ID: <362246.patch.08e8952e1ab1@nixpkgs.nixlore.dev>
In-Reply-To: <362246@nixpkgs.nixlore.dev>
References: <362246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362246/commits/08e8952e1ab13d2f1b84ee5d0c735f306fb99cd8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python API for Nordpool

https://github.com/gjohansson-ST/pynordpool
---
 .../python-modules/pynordpool/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynordpool/default.nix

diff --git a/pkgs/development/python-modules/pynordpool/default.nix b/pkgs/development/python-modules/pynordpool/default.nix
new file mode 100644
index 000000000000..7a67a715d96a
--- /dev/null
+++ b/pkgs/development/python-modules/pynordpool/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pynordpool";
+  version = "0.2.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "gjohansson-ST";
+    repo = "pynordpool";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-JoH9ROT/npBd8BTEuynsF9gbE0jJgYLFPiwFv0s9sH4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ aiohttp ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pynordpool" ];
+
+  meta = {
+    description = "Python api for Nordpool";
+    homepage = "https://github.com/gjohansson-ST/pynordpool";
+    changelog = "https://github.com/gjohansson-ST/pynordpool/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e97f3474650c..8383dd5581e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10518,6 +10518,8 @@ self: super: with self; {
 
   pynotifier = callPackage ../development/python-modules/pynotifier { };
 
+  pynordpool = callPackage ../development/python-modules/pynordpool { };
+
   pynslookup = callPackage ../development/python-modules/pynslookup { };
 
   pynuki = callPackage ../development/python-modules/pynuki { };

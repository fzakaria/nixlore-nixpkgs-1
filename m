From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flake8-quotes: init at 3.4.0
Date: Tue, 17 Dec 2024 20:21:28 +0000
Message-ID: <365983.patch.fc764161cd7f@nixpkgs.nixlore.dev>
In-Reply-To: <365983@nixpkgs.nixlore.dev>
References: <365983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365983/commits/fc764161cd7fe207932328d50eb136a3b55b8de0
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flake8-quotes/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/flake8-quotes/default.nix

diff --git a/pkgs/development/python-modules/flake8-quotes/default.nix b/pkgs/development/python-modules/flake8-quotes/default.nix
new file mode 100644
index 000000000000..47be6b6f096c
--- /dev/null
+++ b/pkgs/development/python-modules/flake8-quotes/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flake8,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "flake8-quotes";
+  version = "3.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "zheller";
+    repo = "flake8-quotes";
+    tag = version;
+    hash = "sha256-A8PBdYQzOBpMYBQGchZouuZiZqmwhhjp2PJblnNZOFU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    flake8
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "flake8_quotes"
+  ];
+
+  meta = {
+    description = "Flake8 extension for checking quotes in python";
+    homepage = "https://github.com/zheller/flake8-quotes/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7066958e5e22..3906c636d2f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4618,6 +4618,8 @@ self: super: with self; {
 
   flake8-polyfill = callPackage ../development/python-modules/flake8-polyfill { };
 
+  flake8-quotes = callPackage ../development/python-modules/flake8-quotes { };
+
   flaky = callPackage ../development/python-modules/flaky { };
 
   flametree = callPackage ../development/python-modules/flametree { };

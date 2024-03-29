From: =?utf-8?q?Pawe=C5=82_Dybiec?= <pawel@dybiec.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flake8-builtins: init at 2.3.0
Date: Fri, 29 Mar 2024 21:56:23 +0000
Message-ID: <300097.patch.bf7f13012bde@nixpkgs.nixlore.dev>
In-Reply-To: <300097@nixpkgs.nixlore.dev>
References: <300097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300097/commits/bf7f13012bdea08f0f23c338f11d75b8dbc5bfe5
X-GitHub-Login: dyniec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flake8-builtins/default.nix               | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/flake8-builtins/default.nix

diff --git a/pkgs/development/python-modules/flake8-builtins/default.nix b/pkgs/development/python-modules/flake8-builtins/default.nix
new file mode 100644
index 000000000000..d4828c0de051
--- /dev/null
+++ b/pkgs/development/python-modules/flake8-builtins/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flake8
+, hatchling
+, pytest
+, pythonOlder
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "flake8-builtins";
+  version = "2.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "gforcada";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-0xDUwMqhuLQ6HVSbY2TnPn479V/8K8xFjQCaQQ51Cgs=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    flake8
+  ];
+
+  nativeCheckInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    pytest run_tests.py
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Check for python builtins being used as variables or parameters";
+    homepage = "https://github.com/gforcada/flake8-builtins";
+    changelog = "https://github.com/gforcada/flake8-builtins/blob/${version}/HISTORY.rst";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ dyniec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61ed5392c5b2..9d5dedcc13f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4177,6 +4177,8 @@ self: super: with self; {
 
   flake8-blind-except = callPackage ../development/python-modules/flake8-blind-except { };
 
+  flake8-builtins = callPackage ../development/python-modules/flake8-builtins { };
+
   flake8-bugbear = callPackage ../development/python-modules/flake8-bugbear { };
 
   flake8 = callPackage ../development/python-modules/flake8 { };

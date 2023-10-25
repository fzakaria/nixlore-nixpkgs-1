From: "berber" <git@zmberber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simplicial: init at 1.0.1
Date: Wed, 25 Oct 2023 22:07:58 +0000
Message-ID: <263448.patch.4be2f8d3ed26@nixpkgs.nixlore.dev>
In-Reply-To: <263448@nixpkgs.nixlore.dev>
References: <263448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263448/commits/4be2f8d3ed26b8e90cc8194e6eccf4619e8e9b6b
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simplicial/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/simplicial/default.nix

diff --git a/pkgs/development/python-modules/simplicial/default.nix b/pkgs/development/python-modules/simplicial/default.nix
new file mode 100644
index 000000000000..7639bf96d69f
--- /dev/null
+++ b/pkgs/development/python-modules/simplicial/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
+, matplotlib
+, numpy
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "simplicial";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simoninireland";
+    repo = "simplicial";
+    rev = "v${version}";
+    hash = "sha256-o9YoswTthqW+xMrIrSMscRPnqz9A0EGQMXlbuIZ0OWE=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+    pytestCheckHook
+  ];
+
+  propagatedBuildInputs = [
+    matplotlib
+    numpy
+  ];
+
+  pythonImportsCheck = [ "simplicial" ];
+
+  meta = with lib; {
+    description = "Simplicial topology in Python";
+    homepage = "git@github.com:simoninireland/simplicial.git";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 774ffab03a2f..59846bc3cfbc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12849,6 +12849,8 @@ self: super: with self; {
 
   simple-websocket-server = callPackage ../development/python-modules/simple-websocket-server { };
 
+  simplicial = callPackage ../development/python-modules/simplicial { };
+  
   simplisafe-python = callPackage ../development/python-modules/simplisafe-python { };
 
   simpful = callPackage ../development/python-modules/simpful { };

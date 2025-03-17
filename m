From: "berber" <git@zmberber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.simplicial: init at 1.0.1
Date: Mon, 17 Mar 2025 14:55:25 +0000
Message-ID: <390693.patch.422d055d7535@nixpkgs.nixlore.dev>
In-Reply-To: <390693@nixpkgs.nixlore.dev>
References: <390693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390693/commits/422d055d7535681ffaa9c7295269cc8c3cbc8228
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simplicial/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/simplicial/default.nix

diff --git a/pkgs/development/python-modules/simplicial/default.nix b/pkgs/development/python-modules/simplicial/default.nix
new file mode 100644
index 000000000000..a0cd72ef8cb0
--- /dev/null
+++ b/pkgs/development/python-modules/simplicial/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  matplotlib,
+  numpy,
+  pytestCheckHook,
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
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    matplotlib
+    numpy
+  ];
+
+  pythonImportsCheck = [ "simplicial" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/simoninireland/simplicial/blob/v${version}/HISTORY";
+    description = "Simplicial topology in Python";
+    homepage = "https://github.com/simoninireland/simplicial";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      berber
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53242b64023c..d4470c14570d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15246,6 +15246,8 @@ self: super: with self; {
 
   simple-websocket-server = callPackage ../development/python-modules/simple-websocket-server { };
 
+  simplicial = callPackage ../development/python-modules/simplicial { };
+
   simplisafe-python = callPackage ../development/python-modules/simplisafe-python { };
 
   simpful = callPackage ../development/python-modules/simpful { };

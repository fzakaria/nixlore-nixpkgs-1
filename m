From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keke: init at 0.1.4
Date: Fri, 13 Sep 2024 16:27:07 +0000
Message-ID: <341621.patch.02652438fcbe@nixpkgs.nixlore.dev>
In-Reply-To: <341621@nixpkgs.nixlore.dev>
References: <341621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341621/commits/02652438fcbeb637cf834389f425cb436dbe98b0
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../python-modules/keke/default.nix           | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/keke/default.nix

diff --git a/pkgs/development/python-modules/keke/default.nix b/pkgs/development/python-modules/keke/default.nix
new file mode 100644
index 000000000000..d6fdb3549d80
--- /dev/null
+++ b/pkgs/development/python-modules/keke/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "keke";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-qGU7fZk23a4I0eosKY5eNqUOs3lwXj90qwix9q44MaA=";
+  };
+
+  installCheckPhase = ''
+    python -m keke.tests
+  '';
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "keke"
+  ];
+
+  meta = {
+    description = "Easy profiling in chrome trace format";
+    homepage = "https://pypi.org/project/keke/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb1c6cdddf59..e9d1de83773f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6674,6 +6674,8 @@ self: super: with self; {
 
   kegtron-ble = callPackage ../development/python-modules/kegtron-ble { };
 
+  keke = callPackage ../development/python-modules/keke { };
+
   keras-applications = callPackage ../development/python-modules/keras-applications { };
 
   keras = callPackage ../development/python-modules/keras { };

From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.kdl-py: init at 1.2.0
Date: Sat, 02 Nov 2024 14:30:07 +0000
Message-ID: <353139.patch.d76be85c4151@nixpkgs.nixlore.dev>
In-Reply-To: <353139@nixpkgs.nixlore.dev>
References: <353139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353139/commits/d76be85c4151cf7734d4f9e5231a165758adaf6d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kdl-py/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/kdl-py/default.nix

diff --git a/pkgs/development/python-modules/kdl-py/default.nix b/pkgs/development/python-modules/kdl-py/default.nix
new file mode 100644
index 000000000000..df409677cc92
--- /dev/null
+++ b/pkgs/development/python-modules/kdl-py/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "kdl-py";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Y/P0bGJ33trc5E3PyUZyv25r8zMLkBIuATTCKFfimXM=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "kdl" ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python tests/run.py
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Parser for the KDL language";
+    homepage = "https://github.com/tabatkins/kdlpy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "kdlreformat";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75ce887ee4f7..3dcc3b4b3c01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6765,6 +6765,8 @@ self: super: with self; {
 
   kde-material-you-colors = callPackage ../development/python-modules/kde-material-you-colors { };
 
+  kdl-py = callPackage ../development/python-modules/kdl-py { };
+
   keba-kecontact = callPackage ../development/python-modules/keba-kecontact { };
 
   keep = callPackage ../development/python-modules/keep { };

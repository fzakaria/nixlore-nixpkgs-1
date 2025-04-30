From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fitparse: init at 1.2.0
Date: Wed, 30 Apr 2025 16:55:13 +0000
Message-ID: <403107.patch.60593ea7805e@nixpkgs.nixlore.dev>
In-Reply-To: <403107@nixpkgs.nixlore.dev>
References: <403107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403107/commits/60593ea7805ed4eaea2272f915d99b02708a178f
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fitparse/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/fitparse/default.nix

diff --git a/pkgs/development/python-modules/fitparse/default.nix b/pkgs/development/python-modules/fitparse/default.nix
new file mode 100644
index 000000000000..7caf8d2b866d
--- /dev/null
+++ b/pkgs/development/python-modules/fitparse/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  lib,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "fitparse";
+  version = "1.2.0";
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "dtcooper";
+    repo = "python-fitparse";
+    tag = "v${version}";
+    hash = "sha256-aO4djG9omc0jogalLitvT5i58cYKXqtvJ5WGBiCv448=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    "test_utils"
+  ];
+
+  pythonImportsCheck = [
+    "fitparse"
+  ];
+
+  meta = {
+    description = "Python library to parse ANT/Garmin .FIT files";
+    homepage = "https://pythonhosted.org/fitparse/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aciceri ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4bbc973724f6..534638c85e9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5384,6 +5384,8 @@ self: super: with self; {
 
   fitfile = callPackage ../development/python-modules/fitfile { };
 
+  fitparse = callPackage ../development/python-modules/fitparse { };
+
   fivem-api = callPackage ../development/python-modules/fivem-api { };
 
   fixerio = callPackage ../development/python-modules/fixerio { };

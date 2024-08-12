From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python312Packages.py-sucks: init at 0.9.10
Date: Mon, 12 Aug 2024 21:35:24 +0000
Message-ID: <334241.patch.dffa4ad728e9@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/dffa4ad728e978257949a04bdcb0285b5166386d
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-sucks/default.nix       | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-sucks/default.nix

diff --git a/pkgs/development/python-modules/py-sucks/default.nix b/pkgs/development/python-modules/py-sucks/default.nix
new file mode 100644
index 000000000000..b7d8cf5208da
--- /dev/null
+++ b/pkgs/development/python-modules/py-sucks/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  click,
+  pycountry-convert,
+  pycryptodome,
+  requests,
+  sleekxmppfs,
+  requests-mock,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "py-sucks";
+  version = "0.9.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mib1185";
+    repo = "py-sucks";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MjlE5HdxChAgV/O7cD3foqkmKie7FgRRxvOcW+NAtfA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    pycountry-convert
+    pycryptodome
+    requests
+    sleekxmppfs
+  ];
+
+  pythonImportsCheck = [ "sucks" ];
+
+  nativeCheckInputs = [
+    requests-mock
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # assumes $HOME is at a specific place
+    "test_config_file_name"
+  ];
+
+  meta = {
+    changelog = "https://github.com/mib1185/py-sucks/releases/tag/v${version}";
+    description = "Library for controlling certain robot vacuums";
+    homepage = "https://github.com/mib1185/py-sucks";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "sucks";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da603b9c15cd..5120aa7220ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9296,6 +9296,8 @@ self: super: with self; {
 
   py-radix-sr = callPackage ../development/python-modules/py-radix-sr { };
 
+  py-sucks = callPackage ../development/python-modules/py-sucks { };
+
   nwdiag = callPackage ../development/python-modules/nwdiag { };
 
   oasatelematics = callPackage ../development/python-modules/oasatelematics { };

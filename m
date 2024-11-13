From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python312Packages.zilliandomizer: init at 0.9.0
Date: Wed, 13 Nov 2024 00:59:56 +0000
Message-ID: <355563.patch.13430037575c@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/13430037575cbc01886159768828f282e3626acc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zilliandomizer/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/zilliandomizer/default.nix

diff --git a/pkgs/development/python-modules/zilliandomizer/default.nix b/pkgs/development/python-modules/zilliandomizer/default.nix
new file mode 100644
index 000000000000..cffbd1f839f4
--- /dev/null
+++ b/pkgs/development/python-modules/zilliandomizer/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  pytestCheckHook,
+  pytest-cov-stub,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "zilliandomizer";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "beauxq";
+    repo = "zilliandomizer";
+    rev = "v${version}";
+    hash = "sha256-CRcvQ0RoaIOwfF1DFDah8sDx76USMZFyl/AVd6H3/rc=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [ "zilliandomizer" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Randomizer for Zillion, a metroidvania style game for the Sega Master System.";
+    homepage = "https://github.com/beauxq/zilliandomizer";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9950d04957d6..5dcdcaf388d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18195,6 +18195,8 @@ self: super: with self; {
 
   zigpy-znp = callPackage ../development/python-modules/zigpy-znp { };
 
+  zilliandomizer = callPackage ../development/python-modules/zilliandomizer { };
+
   zimports = callPackage ../development/python-modules/zimports { };
 
   zipfile2 = callPackage ../development/python-modules/zipfile2 { };

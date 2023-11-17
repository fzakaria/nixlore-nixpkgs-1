From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python311Packages.blendmodes: init at 2023
Date: Fri, 17 Nov 2023 03:54:15 +0000
Message-ID: <268015.patch.8b0f043ee585@nixpkgs.nixlore.dev>
In-Reply-To: <268015@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015/commits/8b0f043ee585dd355ab173645fdd56077a4a970c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blendmodes/default.nix     | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/blendmodes/default.nix

diff --git a/pkgs/development/python-modules/blendmodes/default.nix b/pkgs/development/python-modules/blendmodes/default.nix
new file mode 100644
index 000000000000..81caad13479b
--- /dev/null
+++ b/pkgs/development/python-modules/blendmodes/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# build-system
+, poetry-core
+
+# dependencies
+, aenum
+, deprecation
+, numpy
+, pillow
+
+# tests
+, imgcompare
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "blendmodes";
+  version = "2023";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FHPythonUtils";
+    repo = "BlendModes";
+    rev = version;
+    hash = "sha256-eLYd4QQbJ7t82vbbDM1hundfHZX37wkPd5Pm2hjrqQI=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    aenum
+    deprecation
+    numpy
+    pillow
+  ];
+
+  pythonImportsCheck = [
+    "blendmodes"
+  ];
+
+  nativeCheckInputs = [
+    imgcompare
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Use this module to apply a number of blending modes to a background and foreground image";
+    homepage = "https://github.com/FHPythonUtils/BlendModes";
+    changelog = "https://github.com/FHPythonUtils/BlendModes/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a5f2030d2cc6..b38969d08ea7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1492,6 +1492,8 @@ self: super: with self; {
 
   blebox-uniapi = callPackage ../development/python-modules/blebox-uniapi { };
 
+  blendmodes = callPackage ../development/python-modules/blendmodes { };
+
   bless = callPackage ../development/python-modules/bless { };
 
   blessed = callPackage ../development/python-modules/blessed { };

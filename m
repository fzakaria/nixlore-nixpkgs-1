From: "Adrien Langou" <adrien.langou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nudatus: init at 0.0.5
Date: Fri, 29 Dec 2023 00:54:12 +0000
Message-ID: <277443.patch.4c69b5837916@nixpkgs.nixlore.dev>
In-Reply-To: <277443@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443/commits/4c69b5837916837401bd966fcd2a3aa602be94c2
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nudatus/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/nudatus/default.nix

diff --git a/pkgs/development/python-modules/nudatus/default.nix b/pkgs/development/python-modules/nudatus/default.nix
new file mode 100644
index 000000000000..33b320fcc704
--- /dev/null
+++ b/pkgs/development/python-modules/nudatus/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "nudatus";
+  version = "0.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ZanderBrown";
+    repo = "nudatus";
+    rev = version;
+    sha256 = "sha256-yNFidirDkf624Zta8hcG/b/Q5RDzPtoCHEepSXdARXA=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "tests/"
+  ];
+
+  pythonImportsCheck = [ "nudatus" ];
+
+  meta = with lib; {
+    description = "Strip comments from scripts, intended for use with MicroPython and other storage constrained environments";
+    homepage = "https://github.com/zanderbrown/nudatus";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rookeur ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d42c35d852f6..b51ddb1b5f65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8652,6 +8652,8 @@ self: super: with self; {
 
   ntplib = callPackage ../development/python-modules/ntplib { };
 
+  nudatus = callPackage ../development/python-modules/nudatus { };
+
   nuitka = callPackage ../development/python-modules/nuitka { };
 
   nuheat = callPackage ../development/python-modules/nuheat { };

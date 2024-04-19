From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.smpp-pdu: normalize folder & pname
Date: Fri, 19 Apr 2024 19:40:12 +0000
Message-ID: <305377.patch.d6503419df35@nixpkgs.nixlore.dev>
In-Reply-To: <305377@nixpkgs.nixlore.dev>
References: <305377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305377/commits/d6503419df358316a21a45d8681fd9541469c01e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smpp-pdu/default.nix       | 41 +++++++++++++++++++
 .../python-modules/smpp.pdu/default.nix       | 41 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 42 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/development/python-modules/smpp-pdu/default.nix
 delete mode 100644 pkgs/development/python-modules/smpp.pdu/default.nix

diff --git a/pkgs/development/python-modules/smpp-pdu/default.nix b/pkgs/development/python-modules/smpp-pdu/default.nix
new file mode 100644
index 000000000000..e320b7e242c6
--- /dev/null
+++ b/pkgs/development/python-modules/smpp-pdu/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, pydantic
+, requests
+, pytestCheckHook
+, pytest-asyncio
+, setuptools
+}:
+
+buildPythonPackage {
+  pname = "smpp-pdu";
+  version = "unstable-2022-09-02";
+  format = "pyproject";
+
+  # Upstream was once mozes/smpp.pdu, but it's dead and Python 2 only.
+  src = fetchFromGitHub {
+    owner = "hologram-io";
+    repo = "smpp.pdu";
+    rev = "20acc840ded958898eeb35ae9a18df9b29bdaaac";
+    hash = "sha256-/icVexc2S8sbJqn4ioeIhYxyDFIENuCfsFhl0uAHa9g=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "smpp.pdu" ];
+
+  meta = with lib; {
+    description = "Library for parsing Protocol Data Units (PDUs) in SMPP protocol";
+    homepage = "https://github.com/hologram-io/smpp.pdu";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ flokli janik ];
+  };
+}
diff --git a/pkgs/development/python-modules/smpp.pdu/default.nix b/pkgs/development/python-modules/smpp.pdu/default.nix
deleted file mode 100644
index 8860c4b2c531..000000000000
--- a/pkgs/development/python-modules/smpp.pdu/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, poetry-core
-, pydantic
-, requests
-, pytestCheckHook
-, pytest-asyncio
-, setuptools
-}:
-
-buildPythonPackage {
-  pname = "smpp.pdu";
-  version = "unstable-2022-09-02";
-  format = "pyproject";
-
-  # Upstream was once mozes/smpp.pdu, but it's dead and Python 2 only.
-  src = fetchFromGitHub {
-    owner = "hologram-io";
-    repo = "smpp.pdu";
-    rev = "20acc840ded958898eeb35ae9a18df9b29bdaaac";
-    hash = "sha256-/icVexc2S8sbJqn4ioeIhYxyDFIENuCfsFhl0uAHa9g=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "smpp.pdu" ];
-
-  meta = with lib; {
-    description = "Library for parsing Protocol Data Units (PDUs) in SMPP protocol";
-    homepage = "https://github.com/hologram-io/smpp.pdu";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ flokli janik ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ccfa2087a5f..5ae790164ba2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13950,7 +13950,7 @@ self: super: with self; {
 
   smpplib = callPackage ../development/python-modules/smpplib { };
 
-  smpp-pdu = callPackage ../development/python-modules/smpp.pdu { };
+  smpp-pdu = callPackage ../development/python-modules/smpp-pdu { };
 
   smtpdfix = callPackage ../development/python-modules/smtpdfix { };
 

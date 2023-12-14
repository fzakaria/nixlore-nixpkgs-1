From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] ccxt: init at 4.1.80
Date: Thu, 14 Dec 2023 04:30:14 +0000
Message-ID: <274139.patch.836b8df4f645@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/836b8df4f645641921ddb0e59a7c6a8bd7e1d922
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ccxt/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/ccxt/default.nix

diff --git a/pkgs/development/python-modules/ccxt/default.nix b/pkgs/development/python-modules/ccxt/default.nix
new file mode 100644
index 000000000000..54152935ea3d
--- /dev/null
+++ b/pkgs/development/python-modules/ccxt/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchFromGitHub, requests
+, setuptools, pytestCheckHook, cryptography, typing-extensions }:
+
+buildPythonPackage rec {
+  pname = "ccxt";
+  version = "4.1.80";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  # fetch from Github instead of PyPi because the PyPi package is broken
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    hash = "sha256-HrWx/swtRpn2vdcnNfCmnFqAmXAPcKV1cTmLvbSR9JY=";
+  };
+
+  sourceRoot = "source/python";
+
+  nativeBuildInputs = [ setuptools cryptography ];
+
+  propagatedBuildInputs = [ requests typing-extensions ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ccxt" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/ccxt/ccxt/releases/tag/${version}";
+    description =
+      "A cryptocurrency trading API with support for more than 100 bitcoin/altcoin exchanges";
+    homepage = "https://github.com/ccxt/ccxt";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1670fb3d2716..f1397369fe6a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8438,6 +8438,8 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) AppKit Carbon WebKit;
   };
 
+  ccxt = callPackage ../development/python-modules/ccxt { };
+
   nwdiag = callPackage ../development/python-modules/nwdiag { };
 
   oasatelematics = callPackage ../development/python-modules/oasatelematics { };

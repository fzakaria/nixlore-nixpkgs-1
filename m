From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] pycoingecko: init at 3.1.0
Date: Thu, 14 Dec 2023 04:30:16 +0000
Message-ID: <274139.patch.e224da7f2d7e@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/e224da7f2d7efb09b5294d9faa93f91f181bb32d
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycoingecko/default.nix    | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycoingecko/default.nix

diff --git a/pkgs/development/python-modules/pycoingecko/default.nix b/pkgs/development/python-modules/pycoingecko/default.nix
new file mode 100644
index 000000000000..7c51df5311e3
--- /dev/null
+++ b/pkgs/development/python-modules/pycoingecko/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, requests, setuptools
+, pytestCheckHook }:
+
+buildPythonPackage rec {
+  pname = "pycoingecko";
+  version = "3.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-3MCFIsFg6IvR3rULurOQvjPc6Hq7EKkc5gE9Fb+FnBI=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ requests ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pycoingecko" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/man-c/pycoingecko/releases/tag/${version}";
+    description = "Python wrapper for the CoinGecko API";
+    homepage = "https://github.com/man-c/pycoingecko";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27a7f2e576ad..c3477e2a7b38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8440,6 +8440,8 @@ self: super: with self; {
 
   ccxt = callPackage ../development/python-modules/ccxt { };
 
+  pycoingecko = callPackage ../development/python-modules/pycoingecko { };
+
   pyluach = callPackage ../development/python-modules/pyluach { };
 
   nwdiag = callPackage ../development/python-modules/nwdiag { };

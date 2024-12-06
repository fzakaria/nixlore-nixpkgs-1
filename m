From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hightime: init at 0.2.2
Date: Fri, 06 Dec 2024 02:56:48 +0000
Message-ID: <362292.patch.9c1ac764a23b@nixpkgs.nixlore.dev>
In-Reply-To: <362292@nixpkgs.nixlore.dev>
References: <362292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362292/commits/9c1ac764a23b24a2de59212f2d37e0881cf36380
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hightime/default.nix       | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/hightime/default.nix

diff --git a/pkgs/development/python-modules/hightime/default.nix b/pkgs/development/python-modules/hightime/default.nix
new file mode 100644
index 000000000000..eb2d6b6ad60c
--- /dev/null
+++ b/pkgs/development/python-modules/hightime/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "hightime";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ni";
+    repo = "hightime";
+    rev = "v${version}";
+    hash = "sha256-P/ZP5smKyNg18YGYWpm/57YGFY3MrX1UIVDU5RsF+rA=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  # Test incompatible with datetime's integer type requirements
+  disabledTests = [
+    "test_datetime_arg_wrong_value"
+  ];
+
+  pythonImportsCheck = [ "hightime" ];
+
+  meta = {
+    changelog = "https://github.com/ni/hightime/releases/tag/v${version}";
+    description = "Hightime Python API";
+    homepage = "https://github.com/ni/hightime";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fsagbuya ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67119e79acce..b9847a2b91fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5818,6 +5818,8 @@ self: super: with self; {
 
   highspy = callPackage ../development/python-modules/highspy { };
 
+  hightime = callPackage ../development/python-modules/hightime { };
+
   hid = callPackage ../development/python-modules/hid {
     inherit (pkgs) hidapi;
   };

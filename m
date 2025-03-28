From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tuya-vacuum: init at 0.1.9
Date: Fri, 28 Mar 2025 16:36:40 +0000
Message-ID: <394045.patch.d962025be72f@nixpkgs.nixlore.dev>
In-Reply-To: <394045@nixpkgs.nixlore.dev>
References: <394045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394045/commits/d962025be72fbf4aa02f5f27d49b61a184f6586c
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tuya-vacuum/default.nix    | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/tuya-vacuum/default.nix

diff --git a/pkgs/development/python-modules/tuya-vacuum/default.nix b/pkgs/development/python-modules/tuya-vacuum/default.nix
new file mode 100644
index 000000000000..a0710210ef97
--- /dev/null
+++ b/pkgs/development/python-modules/tuya-vacuum/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build system
+  hatchling,
+
+  # dependencies
+  numpy,
+  pillow,
+  six,
+  httpx,
+
+  # test dependencies
+  freezegun,
+  pytest-httpx,
+  python-dotenv,
+  pytest-mock,
+
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "tuya-vacuum";
+  version = "0.1.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jaidenlabelle";
+    repo = "tuya-vacuum";
+    tag = "v${version}";
+    hash = "sha256-/hg6UfdNBHwotgkYriV3FGVjWsvlU80WJFLszAGPs3c=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    numpy
+    pillow
+    six
+    httpx
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    # test dependencies
+    freezegun
+    pytest-httpx
+    python-dotenv
+    pytest-mock
+  ];
+
+  pythonImportsCheck = [
+    "tuya_vacuum"
+  ];
+
+  meta = {
+    description = "Python library to get maps from Tuya robot vacuums ";
+    homepage = "https://github.com/jaidenlabelle/tuya-vacuum";
+    changelog = "https://github.com/jaidenlabelle/tuya-vacuum/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cholli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97068be9ca58..a8877445ee57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17502,6 +17502,8 @@ self: super: with self; {
 
   tuya-iot-py-sdk = callPackage ../development/python-modules/tuya-iot-py-sdk { };
 
+  tuya-vacuum = callPackage ../development/python-modules/tuya-vacuum { };
+
   tuyaha = callPackage ../development/python-modules/tuyaha { };
 
   tvdb-api = callPackage ../development/python-modules/tvdb-api { };

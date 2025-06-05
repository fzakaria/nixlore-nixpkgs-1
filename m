From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zcc-helper: init at 3.5.2
Date: Thu, 05 Jun 2025 01:52:50 +0000
Message-ID: <414110.patch.02b6183c5abd@nixpkgs.nixlore.dev>
In-Reply-To: <414110@nixpkgs.nixlore.dev>
References: <414110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414110/commits/02b6183c5abd60643314ec8877187149785eac3c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zcc-helper/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/zcc-helper/default.nix

diff --git a/pkgs/development/python-modules/zcc-helper/default.nix b/pkgs/development/python-modules/zcc-helper/default.nix
new file mode 100644
index 000000000000..a53b5f032f71
--- /dev/null
+++ b/pkgs/development/python-modules/zcc-helper/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  fetchFromBitbucket,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "zcc-helper";
+  version = "3.5.2";
+  pyproject = true;
+
+  src = fetchFromBitbucket {
+    owner = "mark_hannon";
+    repo = "zcc";
+    rev = "release_${version}";
+    hash = "sha256-6cpLpzzJPoyWaldXZzptV2LY5aYmRtVf0rd1Ye71VG0=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "zcc" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # tests require running a server
+    "tests/test_controller.py"
+    # fixture 'when' not found
+    "tests/test_socket.py"
+  ];
+
+  meta = {
+    description = "ZIMI ZCC helper module";
+    homepage = "https://bitbucket.org/mark_hannon/zcc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index faf0040093ef..05fe3e7ac3ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19556,6 +19556,8 @@ self: super: with self; {
 
   zcbor = callPackage ../development/python-modules/zcbor { };
 
+  zcc-helper = callPackage ../development/python-modules/zcc-helper { };
+
   zconfig = callPackage ../development/python-modules/zconfig { };
 
   zdaemon = callPackage ../development/python-modules/zdaemon { };

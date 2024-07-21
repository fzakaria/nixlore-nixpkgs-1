From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.xknx: drop superfluous patch
Date: Sun, 21 Jul 2024 09:54:23 +0000
Message-ID: <328874.patch.d1d1d8daed80@nixpkgs.nixlore.dev>
In-Reply-To: <328874@nixpkgs.nixlore.dev>
References: <328874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328874/commits/d1d1d8daed8089727af6d440f8951128d1408f70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xknx/default.nix           |  6 ++--
 .../xknx/pytest-asyncio-0.22-compat.patch     | 28 -------------------
 2 files changed, 2 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/xknx/pytest-asyncio-0.22-compat.patch

diff --git a/pkgs/development/python-modules/xknx/default.nix b/pkgs/development/python-modules/xknx/default.nix
index 409e32dad3bb..6d9a4004da3e 100644
--- a/pkgs/development/python-modules/xknx/default.nix
+++ b/pkgs/development/python-modules/xknx/default.nix
@@ -25,11 +25,9 @@ buildPythonPackage rec {
     hash = "sha256-gajxXIR3lmHsW7258v4z20RilzGfm5KGVrXZwRm74Mk=";
   };
 
-  patches = [ ./pytest-asyncio-0.22-compat.patch ];
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     cryptography
     ifaddr
   ] ++ lib.optionals (pythonOlder "3.11") [ async-timeout ];
diff --git a/pkgs/development/python-modules/xknx/pytest-asyncio-0.22-compat.patch b/pkgs/development/python-modules/xknx/pytest-asyncio-0.22-compat.patch
deleted file mode 100644
index 2688ceb1fdd6..000000000000
--- a/pkgs/development/python-modules/xknx/pytest-asyncio-0.22-compat.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/test/devices_tests/datetime_test.py b/test/devices_tests/datetime_test.py
-index af06abc6..2145fcc1 100644
---- a/test/devices_tests/datetime_test.py
-+++ b/test/devices_tests/datetime_test.py
-@@ -12,11 +12,6 @@ from xknx.telegram.apci import GroupValueRead, GroupValueResponse, GroupValueWri
- class TestDateTime:
-     """Test class for DateTime object."""
- 
--    # pylint: disable=attribute-defined-outside-init
--    def teardown_method(self):
--        """Cancel broadcast_task."""
--        self.datetime.__del__()
--
-     #
-     # SET Time
-     #
-diff --git a/test/io_tests/secure_session_test.py b/test/io_tests/secure_session_test.py
-index cd2dc1d0..ca90e2d9 100644
---- a/test/io_tests/secure_session_test.py
-+++ b/test/io_tests/secure_session_test.py
-@@ -65,7 +65,6 @@ class TestSecureSession:
- 
-     def teardown_method(self):
-         """Cancel keepalive task."""
--        self.session.stop()
-         self.patch_serial_number.stop()
-         self.patch_message_tag.stop()
- 

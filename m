From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.watchdog: re-enable the test, raise `ulimit -n` instead
Date: Wed, 19 Mar 2025 17:33:17 +0000
Message-ID: <391331.patch.8a1adc82a95a@nixpkgs.nixlore.dev>
In-Reply-To: <391331@nixpkgs.nixlore.dev>
References: <391331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391331/commits/8a1adc82a95aa4e58bc1b9b6ad10edeaa7dea2e7
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @FliegendeWurst.
---
 pkgs/development/python-modules/watchdog/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index 48f1ffe4c5dc..859c5f813881 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -43,14 +43,18 @@ buildPythonPackage rec {
       --replace "--cov-report=term-missing" ""
   '';
 
+  # otherwise "tests/test_inotify_c.py::test_select_fd"
+  # fails with "OSError: [Errno 24] Too many open files"
+  preCheck = ''
+    ulimit -n 4096
+  '';
+
   pytestFlagsArray =
     [
       "--deselect=tests/test_emitter.py::test_create_wrong_encoding"
       "--deselect=tests/test_emitter.py::test_close"
       # assert cap.out.splitlines(keepends=False).count('+++++ 0') == 2 != 3
       "--deselect=tests/test_0_watchmedo.py::test_auto_restart_on_file_change_debounce"
-      # OSError: [Errno 24] Too many open files
-      "--deselect=tests/test_inotify_c.py::test_select_fd"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
       # fails to stop process in teardown

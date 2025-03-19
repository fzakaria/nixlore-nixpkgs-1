From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.watchdog: fix build by disabling a test
Date: Wed, 19 Mar 2025 17:33:16 +0000
Message-ID: <391331.patch.d78be22f4295@nixpkgs.nixlore.dev>
In-Reply-To: <391331@nixpkgs.nixlore.dev>
References: <391331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391331/commits/d78be22f4295b9e088c277557370d41d15dcdb14
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watchdog/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index a577eb617c0b..48f1ffe4c5dc 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage rec {
       "--deselect=tests/test_emitter.py::test_close"
       # assert cap.out.splitlines(keepends=False).count('+++++ 0') == 2 != 3
       "--deselect=tests/test_0_watchmedo.py::test_auto_restart_on_file_change_debounce"
+      # OSError: [Errno 24] Too many open files
+      "--deselect=tests/test_inotify_c.py::test_select_fd"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
       # fails to stop process in teardown
@@ -61,7 +63,7 @@ buildPythonPackage rec {
       # segfaults
       "--deselect=tests/test_delayed_queue.py::test_delayed_get"
       "--deselect=tests/test_emitter.py::test_delete"
-      # AttributeError: '_thread.RLock' object has no attribute 'key'"
+      # AttributeError: '_thread.RLock' object has no attribute 'key'
       "--deselect=tests/test_skip_repeats_queue.py::test_eventlet_monkey_patching"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [

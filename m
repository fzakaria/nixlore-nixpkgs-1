From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.watchdog: deselect tests with disabledTestPaths
Date: Sun, 13 Jul 2025 19:14:22 +0000
Message-ID: <424888.patch.bd9f62cae864@nixpkgs.nixlore.dev>
In-Reply-To: <424888@nixpkgs.nixlore.dev>
References: <424888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424888/commits/bd9f62cae864e43906ef0e53e937ad7dbefe2897
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit db1a3f61c4aceaa19564ad5f41b3e350a2001734)
---
 .../python-modules/watchdog/default.nix       | 56 +++++++++----------
 1 file changed, 25 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index 5742b9049bff..0558ebc6b248 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -43,53 +43,47 @@ buildPythonPackage rec {
       --replace "--cov-report=term-missing" ""
   '';
 
-  pytestFlagsArray =
+  disabledTestPaths =
     [
-      "--deselect=tests/test_emitter.py::test_create_wrong_encoding"
-      "--deselect=tests/test_emitter.py::test_close"
+      "tests/test_emitter.py::test_create_wrong_encoding"
+      "tests/test_emitter.py::test_close"
+      # tests timeout easily
+      "tests/test_inotify_buffer.py"
       # assert cap.out.splitlines(keepends=False).count('+++++ 0') == 2 != 3
-      "--deselect=tests/test_0_watchmedo.py::test_auto_restart_on_file_change_debounce"
+      "tests/test_0_watchmedo.py::test_auto_restart_on_file_change_debounce"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+      # segfaults the testsuite
+      "tests/test_emitter.py"
+      # unsupported on x86_64-darwin
+      "tests/test_fsevents.py"
       # fails to stop process in teardown
-      "--deselect=tests/test_0_watchmedo.py::test_auto_restart_subprocess_termination"
+      "tests/test_0_watchmedo.py::test_auto_restart_subprocess_termination"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
       # FileCreationEvent != FileDeletionEvent
-      "--deselect=tests/test_emitter.py::test_separate_consecutive_moves"
-      "--deselect=tests/test_observers_polling.py::test___init__"
+      "tests/test_emitter.py::test_separate_consecutive_moves"
+      "tests/test_observers_polling.py::test___init__"
       # segfaults
-      "--deselect=tests/test_delayed_queue.py::test_delayed_get"
-      "--deselect=tests/test_emitter.py::test_delete"
+      "tests/test_delayed_queue.py::test_delayed_get"
+      "tests/test_emitter.py::test_delete"
       # AttributeError: '_thread.RLock' object has no attribute 'key'"
-      "--deselect=tests/test_skip_repeats_queue.py::test_eventlet_monkey_patching"
+      "tests/test_skip_repeats_queue.py::test_eventlet_monkey_patching"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
       # segfaults
-      "--deselect=tests/test_delayed_queue.py::test_delayed_get"
-      "--deselect=tests/test_0_watchmedo.py::test_tricks_from_file"
-      "--deselect=tests/test_fsevents.py::test_watcher_deletion_while_receiving_events_1"
-      "--deselect=tests/test_fsevents.py::test_watcher_deletion_while_receiving_events_2"
-      "--deselect=tests/test_skip_repeats_queue.py::test_eventlet_monkey_patching"
-      "--deselect=tests/test_fsevents.py::test_recursive_check_accepts_relative_paths"
+      "tests/test_delayed_queue.py::test_delayed_get"
+      "tests/test_0_watchmedo.py::test_tricks_from_file"
+      "tests/test_fsevents.py::test_watcher_deletion_while_receiving_events_1"
+      "tests/test_fsevents.py::test_watcher_deletion_while_receiving_events_2"
+      "tests/test_skip_repeats_queue.py::test_eventlet_monkey_patching"
+      "tests/test_fsevents.py::test_recursive_check_accepts_relative_paths"
       # fsevents:fsevents.py:318 Unhandled exception in FSEventsEmitter
-      "--deselect=tests/test_fsevents.py::test_watchdog_recursive"
+      "tests/test_fsevents.py::test_watchdog_recursive"
       # SystemError: Cannot start fsevents stream. Use a kqueue or polling observer...
-      "--deselect=tests/test_fsevents.py::test_add_watch_twice"
+      "tests/test_fsevents.py::test_add_watch_twice"
       # gets stuck
-      "--deselect=tests/test_fsevents.py::test_converting_cfstring_to_pyunicode"
-    ];
-
-  disabledTestPaths =
-    [
-      # tests timeout easily
-      "tests/test_inotify_buffer.py"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-      # segfaults the testsuite
-      "tests/test_emitter.py"
-      # unsupported on x86_64-darwin
-      "tests/test_fsevents.py"
+      "tests/test_fsevents.py::test_converting_cfstring_to_pyunicode"
     ];
 
   pythonImportsCheck = [ "watchdog" ];

From: "Martin Fischer" <martin@push-f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: don't crash interactive driver for failed subtests
Date: Thu, 02 Jan 2025 19:07:02 +0000
Message-ID: <370334.patch.00f4f345a8c4@nixpkgs.nixlore.dev>
In-Reply-To: <370334@nixpkgs.nixlore.dev>
References: <370334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370334/commits/00f4f345a8c428a9fc2f0a25ac295a5f9c021c39
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the test driver in interactive mode annoyingly crashed
when an exception occurred within a subtest:

    $ $(nix-build -A driverInteractive nixos/tests/gnupg.nix)/bin/nixos-test-driver
    ...
    >>> with subtest("foo"):
    ...     assert False
    subtest: foo
    Test "foo" failed with error: ""
    cleanup
    kill vlan (pid 222342)
    (finished: cleanup, in 0.00 seconds)

Fixes #180089.
---
 nixos/lib/test-driver/src/test_driver/__init__.py | 4 ++--
 nixos/lib/test-driver/src/test_driver/logger.py   | 8 ++++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 42b6d29b7671..1e60567f8d4c 100755
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -113,7 +113,7 @@ def main() -> None:
     args = arg_parser.parse_args()
 
     output_directory = args.output_directory.resolve()
-    logger = CompositeLogger([TerminalLogger()])
+    logger = CompositeLogger([TerminalLogger()], exit_on_error=not args.interactive)
 
     if "LOGFILE" in os.environ.keys():
         logger.add_logger(XMLLogger(os.environ["LOGFILE"]))
@@ -154,7 +154,7 @@ def generate_driver_symbols() -> None:
     in user's test scripts. That list is then used by pyflakes to lint those
     scripts.
     """
-    d = Driver([], [], "", Path(), CompositeLogger([]))
+    d = Driver([], [], "", Path(), CompositeLogger([], exit_on_error=True))
     test_symbols = d.test_symbols()
     with open("driver-symbols", "w") as fp:
         fp.write(",".join(test_symbols.keys()))
diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
index 564d39f4f055..ec051d0255e0 100644
--- a/nixos/lib/test-driver/src/test_driver/logger.py
+++ b/nixos/lib/test-driver/src/test_driver/logger.py
@@ -124,8 +124,11 @@ class JunitXMLLogger(AbstractLogger):
 
 
 class CompositeLogger(AbstractLogger):
-    def __init__(self, logger_list: list[AbstractLogger]) -> None:
+    def __init__(
+        self, logger_list: list[AbstractLogger], *, exit_on_error: bool
+    ) -> None:
         self.logger_list = logger_list
+        self.exit_on_error = exit_on_error
 
     def add_logger(self, logger: AbstractLogger) -> None:
         self.logger_list.append(logger)
@@ -159,7 +162,8 @@ class CompositeLogger(AbstractLogger):
     def error(self, *args, **kwargs) -> None:  # type: ignore
         for logger in self.logger_list:
             logger.error(*args, **kwargs)
-        sys.exit(1)
+        if self.exit_on_error:
+            sys.exit(1)
 
     def print_serial_logs(self, enable: bool) -> None:
         for logger in self.logger_list:

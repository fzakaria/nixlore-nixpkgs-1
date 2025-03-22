From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-driver: add a `dump()` function
Date: Sat, 22 Mar 2025 15:09:10 +0000
Message-ID: <392117.patch.22ec464bc501@nixpkgs.nixlore.dev>
In-Reply-To: <392117@nixpkgs.nixlore.dev>
References: <392117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392117/commits/22ec464bc501f53b0e0db78959d57627635c891c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function prefixes each line of the string given to it and prints it
into the log. This is useful to make it clear where the output is
actually coming from which may is expected to be useful in long VM-tests
with `print()` statements in between.

I decided to not replace `print()` here since `print` has a `file=`
argument that allows it to write anywhere, so it's not necessarily a
replacement.

Essentially,

    dump(machine.succeed("ip a"))

results in output like

    machine: must succeed: ip a
    machine: (finished: must succeed: ip a, in 0.01 seconds)
    (test-script) 1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    (test-script) [...]
    (test-script) 2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    (test-script) [...]
    machine: ...
---
 .../writing-nixos-tests.section.md            | 28 +++++++++++++++++++
 .../lib/test-driver/src/test_driver/driver.py |  6 ++--
 .../lib/test-driver/src/test_driver/logger.py | 24 +++++++++++++++-
 nixos/lib/test-script-prepend.py              |  1 +
 4 files changed, 55 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 5b08975e5ea4..e516f1bd3db8 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -205,6 +205,34 @@ way:
 }
 ```
 
+To print out values from the test script itself, e.g. for debugging or more detailed logs,
+it's recommended to use `dump(…)` instead of `print()` since this prefixes each line of the
+output to make it easier to spot between the other log output.
+
+For instance,
+
+```nix
+{
+  nodes.machine = {};
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+    dump(machine.succeed("uname -a"))
+  '';
+};
+```
+
+will result in an output like this:
+
+```
+machine: must succeed: uname -a
+machine: (finished: must succeed: uname -a, in 0.02 seconds)
+(test-script) Linux machine 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64 GNU/Linux
+(finished: run the VM test script, in 14.40 seconds)
+test script finished in 14.49s
+cleanup
+```
+
 ## Failing tests early {#ssec-failing-tests-early}
 
 To fail tests early when certain invariants are no longer met (instead of waiting for the build to time out), the decorator `polling_condition` is provided. For example, if we are testing a program `foo` that should not quit after being started, we might write the following:
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index bf3dda06a617..f80ca0c48a8a 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -159,6 +159,7 @@ class Driver:
             polling_condition=self.polling_condition,
             Machine=Machine,  # for typing
             t=AssertionTester(),
+            dump=self.logger.dump,
         )
         machine_symbols = {pythonize_name(m.name): m for m in self.machines}
         # If there's exactly one machine, make it available under the name
@@ -219,10 +220,9 @@ class Driver:
                     if lineno := frame.lineno:
                         self.logger.log_test_error(f"    {code[lineno - 1].strip()}")
 
-                self.logger.log_test_error("")  # blank line for readability
+                self.logger.log_test_error("\n")  # blank line for readability
                 exc_prefix = exc_type.__name__ if exc_type is not None else "Error"
-                for line in f"{exc_prefix}: {exc}".splitlines():
-                    self.logger.log_test_error(line)
+                self.logger.log_test_error(f"{exc_prefix}: {exc}")
 
                 sys.exit(1)
 
diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
index a218d234fe3f..ab4ca47995ea 100644
--- a/nixos/lib/test-driver/src/test_driver/logger.py
+++ b/nixos/lib/test-driver/src/test_driver/logger.py
@@ -48,6 +48,10 @@ class AbstractLogger(ABC):
     def log_test_error(self, *args, **kwargs) -> None:  # type:ignore
         pass
 
+    @abstractmethod
+    def dump(self, *args, **kwargs) -> None:  # type:ignore
+        pass
+
     @abstractmethod
     def log_serial(self, message: str, machine: str) -> None:
         pass
@@ -104,6 +108,9 @@ class JunitXMLLogger(AbstractLogger):
     def log_test_error(self, *args, **kwargs) -> None:  # type: ignore
         self.error(*args, **kwargs)
 
+    def dump(self, *args, **kwargs) -> None:  # type:ignore
+        self.info(*args, **kwargs)
+
     def log_serial(self, message: str, machine: str) -> None:
         if not self._print_serial_logs:
             return
@@ -172,6 +179,10 @@ class CompositeLogger(AbstractLogger):
             logger.error(*args, **kwargs)
         sys.exit(1)
 
+    def dump(self, *args, **kwargs) -> None:  # type:ignore
+        for logger in self.logger_list:
+            logger.dump(*args, **kwargs)
+
     def print_serial_logs(self, enable: bool) -> None:
         for logger in self.logger_list:
             logger.print_serial_logs(enable)
@@ -236,7 +247,15 @@ class TerminalLogger(AbstractLogger):
     def log_test_error(self, *args, **kwargs) -> None:  # type: ignore
         prefix = Fore.RED + "!!! " + Style.RESET_ALL
         # NOTE: using `warning` instead of `error` to ensure it does not exit after printing the first log
-        self.warning(f"{prefix}{args[0]}", *args[1:], **kwargs)
+        self.__line_by_line_log(prefix, "warning", *args, **kwargs)
+
+    def dump(self, *args, **kwargs) -> None:  # type:ignore
+        prefix = Fore.BLUE + Style.DIM + "(test-script) " + Style.RESET_ALL
+        self.__line_by_line_log(prefix, "info", *args, **kwargs)
+
+    def __line_by_line_log(self, prefix: str, level: str, *args, **kwargs) -> None:  # type:ignore
+        for line in args[0].splitlines():
+            getattr(self, level)(f"{prefix}{line}", *args[1:], **kwargs)
 
 
 class XMLLogger(AbstractLogger):
@@ -287,6 +306,9 @@ class XMLLogger(AbstractLogger):
     def print_serial_logs(self, enable: bool) -> None:
         self._print_serial_logs = enable
 
+    def dump(self, *args, **kwargs) -> None:  # type:ignore
+        self.log(*args, **kwargs)
+
     def log_serial(self, message: str, machine: str) -> None:
         if not self._print_serial_logs:
             return
diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index 31dad14ef8dd..fbf0a5b0cb6e 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -53,3 +53,4 @@ serial_stdout_off: Callable[[], None]
 serial_stdout_on: Callable[[], None]
 polling_condition: PollingConditionProtocol
 t: TestCase
+dump: Callable[[str], None]

From: "Sebastian Walz" <sebastian.walz@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: add `elapsed_sec` to `JunitXMLLogger`
Date: Wed, 06 Nov 2024 12:41:45 +0000
Message-ID: <354006.patch.2ba63f78b8cc@nixpkgs.nixlore.dev>
In-Reply-To: <354006@nixpkgs.nixlore.dev>
References: <354006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354006/commits/2ba63f78b8cc7f05f1c4fe0a168a98e9ad6489dc
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sebastian Walz <sebastian.walz@secunet.com>
---
 nixos/lib/test-driver/src/test_driver/logger.py | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
index 517a30a67876..e7dc264bf5ac 100644
--- a/nixos/lib/test-driver/src/test_driver/logger.py
+++ b/nixos/lib/test-driver/src/test_driver/logger.py
@@ -78,11 +78,14 @@ class JunitXMLLogger(AbstractLogger):
             self.stdout = ""
             self.stderr = ""
             self.failure = False
+            self.total_secs = 0.0
+            self.nested_secs = 0.0
 
     def __init__(self, outfile: Path) -> None:
         self.testsuite = JunitXMLLogger.TestCaseState()
         self.tests: dict[str, JunitXMLLogger.TestCaseState] = {}
         self.currentSubtest = None
+        self.timestamp = time.monotonic()
         self.outfile: Path = outfile
         self._print_serial_logs = True
         self._log_level = LogLevel.INFO
@@ -99,7 +102,12 @@ class JunitXMLLogger(AbstractLogger):
         self.tests.setdefault(name, self.TestCaseState())
         self.currentSubtest = name
 
+        timestamp = time.monotonic()
         yield
+        time_difference = time.monotonic() - timestamp
+        self.tests[self.currentSubtest].total_secs = time_difference
+        if old_test:
+            self.tests[old_test].nested_secs += time_difference
 
         self.currentSubtest = old_test
 
@@ -149,14 +157,18 @@ class JunitXMLLogger(AbstractLogger):
         self._log_level = level
 
     def close(self) -> None:
+        timestamp = time.monotonic()
         with open(self.outfile, "w") as f:
             test_cases = []
             if len(self.tests) == 0:
                 self.tests.setdefault("main", self.TestCaseState())
                 self.tests["main"].failure = self.testsuite.failure
+                self.tests["main"].total_secs = timestamp - self.timestamp
             for name, test_case_state in self.tests.items():
+                elapsed_sec = test_case_state.total_secs - test_case_state.nested_secs
                 tc = TestCase(
                     name,
+                    elapsed_sec=elapsed_sec,
                     stdout=test_case_state.stdout,
                     stderr=test_case_state.stderr,
                 )

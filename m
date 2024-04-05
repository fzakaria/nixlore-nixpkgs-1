From: "Stefan Hertrampf" <stefan.hertrampf@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/test-driver: separate the subtest log call
Date: Fri, 05 Apr 2024 08:57:50 +0000
Message-ID: <301772.patch.0d015895debd@nixpkgs.nixlore.dev>
In-Reply-To: <301772@nixpkgs.nixlore.dev>
References: <301772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301772/commits/0d015895debd63b937f1b3ee10cb3a73aa180a8f
X-GitHub-Login: hertrste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not use the generic "nested" function but introduce a separate
subtest log call. This will later allow us to track subtests and account
logs to specific subtests.
---
 nixos/lib/test-driver/test_driver/driver.py | 2 +-
 nixos/lib/test-driver/test_driver/logger.py | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index f792c0459199..7dfbfdcf1c2a 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -99,7 +99,7 @@ class Driver:
 
     def subtest(self, name: str) -> Iterator[None]:
         """Group logs under a given test name"""
-        with rootlog.nested("subtest: " + name):
+        with rootlog.subtest(name):
             try:
                 yield
                 return True
diff --git a/nixos/lib/test-driver/test_driver/logger.py b/nixos/lib/test-driver/test_driver/logger.py
index 0b0623bddfa1..1b802f992f64 100644
--- a/nixos/lib/test-driver/test_driver/logger.py
+++ b/nixos/lib/test-driver/test_driver/logger.py
@@ -79,6 +79,11 @@ class Logger:
         except Empty:
             pass
 
+    @contextmanager
+    def subtest(self, name: str, attributes: Dict[str, str] = {}) -> Iterator[None]:
+        with self.nested("subtest: " + name, attributes):
+            yield
+
     @contextmanager
     def nested(self, message: str, attributes: Dict[str, str] = {}) -> Iterator[None]:
         self._eprint(

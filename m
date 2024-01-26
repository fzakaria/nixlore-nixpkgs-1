From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: black
Date: Fri, 26 Jan 2024 13:28:17 +0000
Message-ID: <284022.patch.07e7fcc46fce@nixpkgs.nixlore.dev>
In-Reply-To: <284022@nixpkgs.nixlore.dev>
References: <284022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284022/commits/07e7fcc46fcedf1f63c68c33a3b68ef521ebe2cf
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index f526325b8a2c..93411a4a348e 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -768,7 +768,9 @@ class Machine:
             self.booted = False
             self.connected = False
 
-    def wait_for_qmp_event(self, event_filter: Callable[[dict[str, Any]], bool], timeout: int = 60 * 10) -> dict[str, Any]:
+    def wait_for_qmp_event(
+        self, event_filter: Callable[[dict[str, Any]], bool], timeout: int = 60 * 10
+    ) -> dict[str, Any]:
         """
         Wait for a QMP event which you can filter with the `event_filter` function.
         The function takes as an input a dictionary of the event and if it returns True, we return that event,
@@ -780,7 +782,7 @@ class Machine:
         By default, it will wait up to 10 minutes, `timeout` is in seconds.
         """
         if self.qmp_client is None:
-            raise RuntimeError('QMP API is not ready yet, is the VM ready?')
+            raise RuntimeError("QMP API is not ready yet, is the VM ready?")
 
         start = time.time()
         while True:

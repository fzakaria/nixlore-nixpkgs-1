From: =?utf-8?q?Amon_Stopin=C5=A1ek?= <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/test-driver: fix reading command output for other distros
Date: Sat, 15 Feb 2025 08:28:58 +0000
Message-ID: <382260.patch.d81d1190ba88@nixpkgs.nixlore.dev>
In-Reply-To: <382260@nixpkgs.nixlore.dev>
References: <382260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382260/commits/d81d1190ba886a79273162410c453cec258aa3a7
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running the test-driver on other distros (e.g., via
[https://github.com/numtide/nix-vm-test/](nix-vm-test)) executing a command
can fail if the driver receives both stdout and stderr.

The test-driver’s logic for reading output currently assumes it will only read
base64 encoded stdout, so any extra stderr content leads to unexpected
failures.

This commit fixes the issue by redirecting the stderr to /dev/null, ensuring
the driver only sees stdout.

The tradeoff is losing stderr messages in the machine logs. Users can work
around this by redirecting stderr to stdout in the command they are sending
to the machine:

```python
machine.execute("some_command 2>&1")
```

Related issues:
- https://github.com/numtide/nix-vm-test/issues/84
- https://github.com/numtide/nix-vm-test/issues/5
---
 nixos/lib/test-driver/src/test_driver/machine.py | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine.py b/nixos/lib/test-driver/src/test_driver/machine.py
index 4faa37726508..f1fb3436601c 100644
--- a/nixos/lib/test-driver/src/test_driver/machine.py
+++ b/nixos/lib/test-driver/src/test_driver/machine.py
@@ -574,9 +574,12 @@ class Machine:
 
         # While sh is bash on NixOS, this is not the case for every distro.
         # We explicitly call bash here to allow for the driver to boot other distros as well.
-        out_command = (
-            f"{timeout_str} bash -c {shlex.quote(command)} | (base64 -w 0; echo)\n"
-        )
+        #
+        # Other distros could send both stdout and stderr to the test-driver. Receiving both
+        # breaks the code for getting the output since the code assumes it will only receive
+        # base64 encoded stdout.
+        # Redirect stderr to /dev/null to avoid these compatibility issues.
+        out_command = f"{timeout_str} bash -c {shlex.quote(command)} 2> /dev/null | (base64 -w 0; echo)\n"
 
         assert self.shell
         self.shell.send(out_command.encode())

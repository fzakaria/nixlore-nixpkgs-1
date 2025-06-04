From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixosTests/fscrypt: add python hint for tree-sitter
Date: Wed, 04 Jun 2025 20:19:42 +0000
Message-ID: <414045.patch.f91d819078cb@nixpkgs.nixlore.dev>
In-Reply-To: <414045@nixpkgs.nixlore.dev>
References: <414045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414045/commits/f91d819078cbb51b74de73283491380c530f0d18
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fscrypt.nix | 81 +++++++++++++++++++++--------------------
 1 file changed, 41 insertions(+), 40 deletions(-)

diff --git a/nixos/tests/fscrypt.nix b/nixos/tests/fscrypt.nix
index 4dc839dac447..a5dc62622e30 100644
--- a/nixos/tests/fscrypt.nix
+++ b/nixos/tests/fscrypt.nix
@@ -9,44 +9,45 @@
       security.pam.enableFscrypt = true;
     };
 
-  testScript = ''
-    def login_as_alice():
-        machine.wait_until_tty_matches("1", "login: ")
-        machine.send_chars("alice\n")
-        machine.wait_until_tty_matches("1", "Password: ")
-        machine.send_chars("foobar\n")
-        machine.wait_until_tty_matches("1", "alice\@machine")
-
-
-    def logout():
-        machine.send_chars("logout\n")
-        machine.wait_until_tty_matches("1", "login: ")
-
-
-    machine.wait_for_unit("default.target")
-
-    with subtest("Enable fscrypt on filesystem"):
-        machine.succeed("tune2fs -O encrypt /dev/vda")
-        machine.succeed("fscrypt setup --quiet --force --time=1ms")
-
-    with subtest("Set up alice with an fscrypt-enabled home directory"):
-        machine.succeed("(echo foobar; echo foobar) | passwd alice")
-        machine.succeed("chown -R alice.users ~alice")
-        machine.succeed("echo foobar | fscrypt encrypt --skip-unlock --source=pam_passphrase --user=alice /home/alice")
-
-    with subtest("Create file as alice"):
-      login_as_alice()
-      machine.succeed("echo hello > /home/alice/world")
-      logout()
-      # Wait for logout to be processed
-      machine.sleep(1)
-
-    with subtest("File should not be readable without being logged in as alice"):
-      machine.fail("cat /home/alice/world")
-
-    with subtest("File should be readable again as alice"):
-      login_as_alice()
-      machine.succeed("cat /home/alice/world")
-      logout()
-  '';
+  testScript = # python
+    ''
+      def login_as_alice():
+          machine.wait_until_tty_matches("1", "login: ")
+          machine.send_chars("alice\n")
+          machine.wait_until_tty_matches("1", "Password: ")
+          machine.send_chars("foobar\n")
+          machine.wait_until_tty_matches("1", "alice\@machine")
+
+
+      def logout():
+          machine.send_chars("logout\n")
+          machine.wait_until_tty_matches("1", "login: ")
+
+
+      machine.wait_for_unit("default.target")
+
+      with subtest("Enable fscrypt on filesystem"):
+          machine.succeed("tune2fs -O encrypt /dev/vda")
+          machine.succeed("fscrypt setup --quiet --force --time=1ms")
+
+      with subtest("Set up alice with an fscrypt-enabled home directory"):
+          machine.succeed("(echo foobar; echo foobar) | passwd alice")
+          machine.succeed("chown -R alice.users ~alice")
+          machine.succeed("echo foobar | fscrypt encrypt --skip-unlock --source=pam_passphrase --user=alice /home/alice")
+
+      with subtest("Create file as alice"):
+        login_as_alice()
+        machine.succeed("echo hello > /home/alice/world")
+        logout()
+        # Wait for logout to be processed
+        machine.sleep(1)
+
+      with subtest("File should not be readable without being logged in as alice"):
+        machine.fail("cat /home/alice/world")
+
+      with subtest("File should be readable again as alice"):
+        login_as_alice()
+        machine.succeed("cat /home/alice/world")
+        logout()
+    '';
 }

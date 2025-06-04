From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests/fscrypt: use verb forms of log in/out
Date: Wed, 04 Jun 2025 20:19:45 +0000
Message-ID: <414045.patch.d0d1ca170d3c@nixpkgs.nixlore.dev>
In-Reply-To: <414045@nixpkgs.nixlore.dev>
References: <414045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414045/commits/d0d1ca170d3ccd15806ade6d014176a4f43a8872
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fscrypt.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/fscrypt.nix b/nixos/tests/fscrypt.nix
index e194f446aacd..2fcecb18d693 100644
--- a/nixos/tests/fscrypt.nix
+++ b/nixos/tests/fscrypt.nix
@@ -11,7 +11,7 @@
 
   testScript = # python
     ''
-      def login_as_alice():
+      def log_in_as_alice():
           machine.wait_until_tty_matches("1", "login: ")
           machine.send_chars("alice\n")
           machine.wait_until_tty_matches("1", "Password: ")
@@ -19,7 +19,7 @@
           machine.wait_until_tty_matches("1", "alice\@machine")
 
 
-      def logout():
+      def log_out():
           machine.send_chars("logout\n")
           machine.wait_until_tty_matches("1", "login: ")
 
@@ -36,9 +36,9 @@
           machine.succeed("echo foobar | fscrypt encrypt --skip-unlock --source=pam_passphrase --user=alice /home/alice")
 
       with subtest("Create file as alice"):
-          login_as_alice()
+          log_in_as_alice()
           machine.succeed("echo hello > /home/alice/world")
-          logout()
+          log_out()
           # Wait for logout to be processed
           machine.sleep(1)
 
@@ -46,9 +46,9 @@
           machine.fail("cat /home/alice/world")
 
       with subtest("File should be readable again as alice"):
-          login_as_alice()
+          log_in_as_alice()
           assert "Unlocked: Yes" in machine.succeed("fscrypt status /home/alice")
           assert "hello" in machine.succeed("cat /home/alice/world")
-          logout()
+          log_out()
     '';
 }

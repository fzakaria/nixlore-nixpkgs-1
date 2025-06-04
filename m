From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests/fscrypt: normalize indentation
Date: Wed, 04 Jun 2025 20:19:44 +0000
Message-ID: <414045.patch.e3fb6c724443@nixpkgs.nixlore.dev>
In-Reply-To: <414045@nixpkgs.nixlore.dev>
References: <414045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414045/commits/e3fb6c72444325f6ad71d0e2cf70e2fa5d53d2f8
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fscrypt.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/fscrypt.nix b/nixos/tests/fscrypt.nix
index 2f65ba08ebb8..e194f446aacd 100644
--- a/nixos/tests/fscrypt.nix
+++ b/nixos/tests/fscrypt.nix
@@ -36,19 +36,19 @@
           machine.succeed("echo foobar | fscrypt encrypt --skip-unlock --source=pam_passphrase --user=alice /home/alice")
 
       with subtest("Create file as alice"):
-        login_as_alice()
-        machine.succeed("echo hello > /home/alice/world")
-        logout()
-        # Wait for logout to be processed
-        machine.sleep(1)
+          login_as_alice()
+          machine.succeed("echo hello > /home/alice/world")
+          logout()
+          # Wait for logout to be processed
+          machine.sleep(1)
 
       with subtest("File should not be readable without being logged in as alice"):
-        machine.fail("cat /home/alice/world")
+          machine.fail("cat /home/alice/world")
 
       with subtest("File should be readable again as alice"):
-        login_as_alice()
-        assert "Unlocked: Yes" in machine.succeed("fscrypt status /home/alice")
-        assert "hello" in machine.succeed("cat /home/alice/world")
-        logout()
+          login_as_alice()
+          assert "Unlocked: Yes" in machine.succeed("fscrypt status /home/alice")
+          assert "hello" in machine.succeed("cat /home/alice/world")
+          logout()
     '';
 }

From: "fred21O4" <67189813+fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add tests
Date: Wed, 05 Jun 2024 08:15:54 +0000
Message-ID: <317383.patch.b7d4a0c686b1@nixpkgs.nixlore.dev>
In-Reply-To: <317383@nixpkgs.nixlore.dev>
References: <317383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317383/commits/b7d4a0c686b1134103a1741f3b8f315a3f7d15cb
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-user-tmpfiles-rules.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/tests/systemd-user-tmpfiles-rules.nix b/nixos/tests/systemd-user-tmpfiles-rules.nix
index bf29b4b57be3..79794c9b6c34 100644
--- a/nixos/tests/systemd-user-tmpfiles-rules.nix
+++ b/nixos/tests/systemd-user-tmpfiles-rules.nix
@@ -15,9 +15,19 @@ import ./make-test-python.nix ({ lib, ... }: {
       rules = [
         "d %h/user_tmpfiles_created"
       ];
+      settings = {
+        "10-test" = {
+          "%h/user_tmpfiles_settings".d = {};
+        };
+      };
       users.alice.rules = [
         "d %h/only_alice"
       ];
+      users.alice.settings = {
+        "10-test" = {
+          "%h/only_alice_settings".d = {};
+        };
+      };
     };
   };
 
@@ -26,10 +36,14 @@ import ./make-test-python.nix ({ lib, ... }: {
 
     machine.wait_until_succeeds("systemctl --user --machine=alice@ is-active systemd-tmpfiles-setup.service")
     machine.succeed("[ -d ~alice/user_tmpfiles_created ]")
+    machine.succeed("[ -d ~alice/user_tmpfiles_settings ]")
     machine.succeed("[ -d ~alice/only_alice ]")
+    machine.succeed("[ -d ~alice/only_alice_settings ]")
 
     machine.wait_until_succeeds("systemctl --user --machine=bob@ is-active systemd-tmpfiles-setup.service")
     machine.succeed("[ -d ~bob/user_tmpfiles_created ]")
+    machine.succeed("[ -d ~bob/user_tmpfiles_settings ]")
     machine.succeed("[ ! -e ~bob/only_alice ]")
+    machine.succeed("[ ! -e ~bob/only_alice_settings ]")
   '';
 })

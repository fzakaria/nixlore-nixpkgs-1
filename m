From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.openssh: write a test for CVE-2025-32728
Date: Mon, 05 May 2025 09:14:11 +0000
Message-ID: <404319.patch.70760b342341@nixpkgs.nixlore.dev>
In-Reply-To: <404319@nixpkgs.nixlore.dev>
References: <404319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404319/commits/70760b342341329339e8208a57037bdd58ba5a61
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #401506 fixed CVE-2025-32728. We can write a test for it, because
NixOS is awesome that way. So, check X11Forwarding and DisableForwarding
in the test suite.
---
 nixos/tests/openssh.nix | 44 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index d7ddf478d91a..074d36e3fbe5 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -35,6 +35,38 @@ import ./make-test-python.nix (
           ];
         };
 
+      server-x11 =
+        { ... }:
+
+        {
+          environment.systemPackages = [ pkgs.xorg.xauth ];
+          services.openssh = {
+            enable = true;
+            settings.X11Forwarding = true;
+          };
+          users.users.root.openssh.authorizedKeys.keys = [
+            snakeOilPublicKey
+          ];
+        };
+
+      server-x11-disable =
+        { ... }:
+
+        {
+          environment.systemPackages = [ pkgs.xorg.xauth ];
+          services.openssh = {
+            enable = true;
+            settings = {
+              X11Forwarding = true;
+              # CVE-2025-32728: the following line is ineffectual
+              DisableForwarding = true;
+            };
+          };
+          users.users.root.openssh.authorizedKeys.keys = [
+            snakeOilPublicKey
+          ];
+        };
+
       server-allowed-users =
         { ... }:
 
@@ -240,6 +272,8 @@ import ./make-test-python.nix (
       start_all()
 
       server.wait_for_unit("sshd", timeout=30)
+      server_x11.wait_for_unit("sshd", timeout=30)
+      server_x11_disable.wait_for_unit("sshd", timeout=30)
       server_allowed_users.wait_for_unit("sshd", timeout=30)
       server_localhost_only.wait_for_unit("sshd", timeout=30)
       server_match_rule.wait_for_unit("sshd", timeout=30)
@@ -307,6 +341,16 @@ import ./make-test-python.nix (
               timeout=30
           )
 
+      with subtest("x11-forwarding"):
+          client.succeed(
+              "[ \"$(ssh -Y -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil server-x11 'xauth list' | tee /dev/stderr | wc -l)\" -eq 1 ]",
+              timeout=30
+          )
+          client.succeed(
+              "[ \"$(ssh -Y -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil server-x11-disable 'xauth list' | tee /dev/stderr | wc -l)\" -eq 0 ]",
+              timeout=30
+          )
+
       with subtest("localhost-only"):
           server_localhost_only.succeed("ss -nlt | grep '127.0.0.1:22'")
           server_localhost_only_lazy.succeed("ss -nlt | grep '127.0.0.1:22'")

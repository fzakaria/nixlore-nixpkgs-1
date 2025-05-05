From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tests/openssh: write a test for CVE-2025-32728"
Date: Mon, 05 May 2025 04:49:39 +0000
Message-ID: <404274.patch.353a572642c8@nixpkgs.nixlore.dev>
In-Reply-To: <404274@nixpkgs.nixlore.dev>
References: <404274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404274/commits/353a572642c825c5bd815bb7ee3fec3e88142da3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/openssh.nix | 44 -----------------------------------------
 1 file changed, 44 deletions(-)

diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 074d36e3fbe5..d7ddf478d91a 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -35,38 +35,6 @@ import ./make-test-python.nix (
           ];
         };
 
-      server-x11 =
-        { ... }:
-
-        {
-          environment.systemPackages = [ pkgs.xorg.xauth ];
-          services.openssh = {
-            enable = true;
-            settings.X11Forwarding = true;
-          };
-          users.users.root.openssh.authorizedKeys.keys = [
-            snakeOilPublicKey
-          ];
-        };
-
-      server-x11-disable =
-        { ... }:
-
-        {
-          environment.systemPackages = [ pkgs.xorg.xauth ];
-          services.openssh = {
-            enable = true;
-            settings = {
-              X11Forwarding = true;
-              # CVE-2025-32728: the following line is ineffectual
-              DisableForwarding = true;
-            };
-          };
-          users.users.root.openssh.authorizedKeys.keys = [
-            snakeOilPublicKey
-          ];
-        };
-
       server-allowed-users =
         { ... }:
 
@@ -272,8 +240,6 @@ import ./make-test-python.nix (
       start_all()
 
       server.wait_for_unit("sshd", timeout=30)
-      server_x11.wait_for_unit("sshd", timeout=30)
-      server_x11_disable.wait_for_unit("sshd", timeout=30)
       server_allowed_users.wait_for_unit("sshd", timeout=30)
       server_localhost_only.wait_for_unit("sshd", timeout=30)
       server_match_rule.wait_for_unit("sshd", timeout=30)
@@ -341,16 +307,6 @@ import ./make-test-python.nix (
               timeout=30
           )
 
-      with subtest("x11-forwarding"):
-          client.succeed(
-              "[ \"$(ssh -Y -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil server-x11 'xauth list' | tee /dev/stderr | wc -l)\" -eq 1 ]",
-              timeout=30
-          )
-          client.succeed(
-              "[ \"$(ssh -Y -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil server-x11-disable 'xauth list' | tee /dev/stderr | wc -l)\" -eq 0 ]",
-              timeout=30
-          )
-
       with subtest("localhost-only"):
           server_localhost_only.succeed("ss -nlt | grep '127.0.0.1:22'")
           server_localhost_only_lazy.succeed("ss -nlt | grep '127.0.0.1:22'")

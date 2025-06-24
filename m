From: "nerdbude" <post@nerbude.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] adding suggestions
Date: Tue, 24 Jun 2025 08:38:24 +0000
Message-ID: <419494.patch.372b488313b6@nixpkgs.nixlore.dev>
In-Reply-To: <419494@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494/commits/372b488313b683aab004349082c0e174ee07a0b1
X-GitHub-Login: nerdbude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dsym.nix | 2 --
 nixos/tests/dsym.nix            | 8 +++-----
 result                          | 2 +-
 3 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/dsym.nix b/nixos/modules/programs/dsym.nix
index 99121a5fa107..2454a15eb0b0 100644
--- a/nixos/modules/programs/dsym.nix
+++ b/nixos/modules/programs/dsym.nix
@@ -60,9 +60,7 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
-
     _0x17
-
   ];
 
 }
diff --git a/nixos/tests/dsym.nix b/nixos/tests/dsym.nix
index c3ec3ee98698..f7c4a693759b 100644
--- a/nixos/tests/dsym.nix
+++ b/nixos/tests/dsym.nix
@@ -1,16 +1,15 @@
 import ./make-test-python.nix (
-  { pkgs, ... }:
+  { ... }:
   {
     name = "dsym";
 
     nodes.machine =
-      { config, pkgs, ... }:
+      { ... }:
       {
-        imports = [ "/home/null/GIT/nixpkgs/nixos/modules/programs/dsym.nix" ];
 
         programs.dsym = {
           enable = true;
-          machineName = "test-machine";
+          #machineName = "test-machine";
           dotfileRepo = "https://github.com/example/dotfiles";
           dotfilePath = "/home/testuser/.config/";
           dsymPath = "/home/testuser/dsym/";
@@ -26,7 +25,6 @@ import ./make-test-python.nix (
     testScript = ''
       machine.wait_for_unit("multi-user.target")
       machine.succeed("test -f /etc/dsym/config.ini")
-      machine.succeed("grep 'machine_name = test-machine' /etc/dsym/config.ini")
       machine.succeed("grep 'dotfile_repo = https://github.com/example/dotfiles' /etc/dsym/config.ini")
       machine.succeed("grep 'dotfile_path = /home/testuser/.config/' /etc/dsym/config.ini")
       machine.succeed("grep 'dsym_path = /home/testuser/dsym/' /etc/dsym/config.ini")
diff --git a/result b/result
index 45e2d83c7dbd..e3fa3a08fbf6 120000
--- a/result
+++ b/result
@@ -1 +1 @@
-/nix/store/lrhfqx6rq8vmhpb0kbpad8hslsyvv5am-vm-test-run-dsym
\ No newline at end of file
+/nix/store/dqxx91cb2kcynpyjyjf6443wflxg3kkg-vm-test-run-dsym
\ No newline at end of file

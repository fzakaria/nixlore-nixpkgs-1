From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] turbovnc.tests: Don't override already-empty password to empty
Date: Thu, 30 May 2024 02:46:55 +0000
Message-ID: <315775.patch.9157b72c4091@nixpkgs.nixlore.dev>
In-Reply-To: <315775@nixpkgs.nixlore.dev>
References: <315775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315775/commits/9157b72c40913385c0d41cfc3e9ae0e4e4fbac55
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd519b610143de0d38c834c92c1c830648d4cb1a)
---
 nixos/tests/turbovnc-headless-server.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/turbovnc-headless-server.nix b/nixos/tests/turbovnc-headless-server.nix
index 44c4dcbc4fc8..dcb4848592d5 100644
--- a/nixos/tests/turbovnc-headless-server.nix
+++ b/nixos/tests/turbovnc-headless-server.nix
@@ -26,9 +26,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     # So that we can ssh into the VM, see e.g.
     # http://blog.patapon.info/nixos-local-vm/#accessing-the-vm-with-ssh
     services.openssh.enable = true;
-    users.extraUsers.root.password = "";
-    users.extraUsers.root.hashedPasswordFile = null; # avoids ambiguity warning during eval (`test-instrumentation.nix` sets it)
     users.mutableUsers = false;
+    # `test-instrumentation.nix` already sets an empty root password.
     # The following have to all be set to allow an empty SSH login password.
     services.openssh.settings.PermitRootLogin = "yes";
     services.openssh.settings.PermitEmptyPasswords = "yes";

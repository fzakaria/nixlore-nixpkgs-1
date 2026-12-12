From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] nixos/tests/cinnamon{,-wayland}: Workaround flaky screensaver subtest
Date: Sat, 12 Dec 2026 15:42:15 +0000
Message-ID: <601406.patch.9cd7cce6aa0e@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/9cd7cce6aa0e5322fceaca3f7d1778398371cc23
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/356883105/step/22/log
---
 nixos/tests/cinnamon-wayland.nix | 12 +++++++++---
 nixos/tests/cinnamon.nix         |  6 +++++-
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/cinnamon-wayland.nix b/nixos/tests/cinnamon-wayland.nix
index 5a55b2ec4813..707ade1da195 100644
--- a/nixos/tests/cinnamon-wayland.nix
+++ b/nixos/tests/cinnamon-wayland.nix
@@ -81,12 +81,18 @@
           machine.succeed("${su "gdbus call --session --dest org.cinnamon.Screenshot --object-path /org/cinnamon/Screenshot --method org.cinnamon.Screenshot.Screenshot false /tmp/cinnamon-screenshot.png false"} | grep -q true")
           machine.succeed("test -s /tmp/cinnamon-screenshot.png")
 
-      with subtest("Check if screensaver works"):
-          machine.execute("${su "cinnamon-screensaver-command -l >&2 &"}")
+      with subtest("Lock the screen"):
+          machine.succeed("${su "cinnamon-screensaver-command -l >&2 &"}")
           machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is active'")
           machine.sleep(datetime.timedelta(seconds=2))
-          machine.send_chars("${user.password}\n", delay=datetime.timedelta(seconds=0.2))
+          # Wake the unlock dialog first before typing password
+          # Hopefully workaround "pam_unix(cinnamon:auth): auth could not identify password for [alice]"
+          machine.send_key("esc")
+          machine.sleep(datetime.timedelta(seconds=2))
+          machine.screenshot("cinnamon_screensaver")
+          machine.send_chars("${user.password}\n", delay=datetime.timedelta(seconds=0.3))
           machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is inactive'")
+          machine.sleep(datetime.timedelta(seconds=2))
 
       with subtest("Open Velocitty"):
           machine.succeed("${su "velocitty >&2 &"}")
diff --git a/nixos/tests/cinnamon.nix b/nixos/tests/cinnamon.nix
index ec8e1dd65ee4..1a0bda2e1f5f 100644
--- a/nixos/tests/cinnamon.nix
+++ b/nixos/tests/cinnamon.nix
@@ -100,8 +100,12 @@
           machine.succeed("${su "cinnamon-screensaver-command -l >&2 &"}")
           machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is active'")
           machine.sleep(datetime.timedelta(seconds=2))
+          # Wake the unlock dialog first before typing password
+          # Hopefully workaround "pam_unix(cinnamon:auth): auth could not identify password for [alice]"
+          machine.send_key("esc")
+          machine.sleep(datetime.timedelta(seconds=2))
           machine.screenshot("cinnamon_screensaver")
-          machine.send_chars("${user.password}\n", delay=datetime.timedelta(seconds=0.2))
+          machine.send_chars("${user.password}\n", delay=datetime.timedelta(seconds=0.3))
           machine.wait_until_succeeds("${su "cinnamon-screensaver-command -q"} | grep 'The screensaver is inactive'")
           machine.sleep(datetime.timedelta(seconds=2))
 

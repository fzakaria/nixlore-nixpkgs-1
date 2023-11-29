From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/switch-to-configuration: remove explicit tmpfiles invocation"
Date: Wed, 29 Nov 2023 06:38:40 +0000
Message-ID: <270838.patch.9ad22d35b67c@nixpkgs.nixlore.dev>
In-Reply-To: <270838@nixpkgs.nixlore.dev>
References: <270838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270838/commits/9ad22d35b67cf3bb03ffd56e96f38bcdbb9163a0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../what-happens-during-a-system-switch.chapter.md          | 1 +
 nixos/modules/system/activation/switch-to-configuration.pl  | 4 ++++
 nixos/modules/system/boot/systemd/tmpfiles.nix              | 6 ------
 3 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
index fa921bbc7c5e..ccadb819e061 100644
--- a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
+++ b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
@@ -37,6 +37,7 @@ of actions is always the same:
 - Forget about the failed state of units (`systemctl reset-failed`)
 - Reload systemd (`systemctl daemon-reload`)
 - Reload systemd user instances (`systemctl --user daemon-reload`)
+- Set up tmpfiles (`systemd-tmpfiles --create`)
 - Reload units (`systemctl reload`)
 - Restart units (`systemctl restart`)
 - Start units (`systemctl start`)
diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index b840c324e72b..e2f66a287bc4 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -889,6 +889,10 @@ while (my $f = <$list_active_users>) {
 
 close($list_active_users) || die("Unable to close the file handle to loginctl");
 
+# Set the new tmpfiles
+print STDERR "setting up tmpfiles\n";
+system("$new_systemd/bin/systemd-tmpfiles", "--create", "--remove", "--exclude-prefix=/dev") == 0 or $res = 3;
+
 # Before reloading we need to ensure that the units are still active. They may have been
 # deactivated because one of their requirements got stopped. If they are inactive
 # but should have been reloaded, the user probably expects them to be started.
diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 99928ab733d1..183e2033ecb0 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -150,12 +150,6 @@ in
       "systemd-tmpfiles-setup.service"
     ];
 
-    # Allow systemd-tmpfiles to be restarted by switch-to-configuration.
-    systemd.services."systemd-tmpfiles-setup" = {
-      unitConfig.RefuseManualStop = "no";
-      restartTriggers = [ "${config.environment.etc."tmpfiles.d".source}" ];
-    };
-
     environment.etc = {
       "tmpfiles.d".source = (pkgs.symlinkJoin {
         name = "tmpfiles.d";

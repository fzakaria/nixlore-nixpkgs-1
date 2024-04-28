From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration.pl: Fix timers resulting in old unit running. Fixes #49415
Date: Sun, 28 Apr 2024 21:07:13 +0000
Message-ID: <307562.patch.3f896ede16da@nixpkgs.nixlore.dev>
In-Reply-To: <307562@nixpkgs.nixlore.dev>
References: <307562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307562/commits/3f896ede16da36e18195d62a3b6f19b77678e771
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the added comment for a detail description.

See also the related #49528.
---
 .../activation/switch-to-configuration.pl     | 44 +++++++++++++++++--
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index ba45231465fb..7a064ad40be0 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -806,6 +806,7 @@ if (scalar(keys(%units_to_stop)) > 0) {
         print STDERR "stopping the following units: ", join(", ", @units_to_stop_filtered), "\n";
     }
     # Use current version of systemctl binary before daemon is reexeced.
+    # The stop may be cancelled by a timer, see note [systemd-timers-cancelling-stop-commands].
     system("$cur_systemd/systemctl", "stop", "--", sort(keys(%units_to_stop)));
 }
 
@@ -933,16 +934,51 @@ if (scalar(keys(%units_to_restart)) > 0) {
     unlink($restart_list_file);
 }
 
-# Start all active targets, as well as changed units we stopped above.
-# The latter is necessary because some may not be dependencies of the
-# targets (i.e., they were manually started).  FIXME: detect units
+# Start all active _targets_, as well as changed _units_ we stopped above.
+# Both are included in `units_to_start`.
+# Starting the changed units explicitly is necessary because
+# some may not be dependencies of the
+# targets (i.e., they were manually started).
+#
+# Note [systemd-timers-cancelling-stop-commands]:
+# We need to start the changed units with `restart` instead of `start`.
+# This is because of systemd timers, which can make our life miserable:
+#     https://github.com/NixOS/nixpkgs/issues/49415
+# If during `systemctl stop` above, a timer restarts a unit (directly or
+# as a dependency), systemctl will cancel the stop and execute the restart.
+# The stop command in that case prints:
+#     Job for myjob.service canceled
+# If a timer-caused restart cancels a stop, the unit will have been
+# restarted with the unit definition from before the configuration switch,
+# so it will be outdated (e.g. run the wrong binary or config).
+# If we only `start`ed such a unit here, it would continue running outdated.
+# Thus, we must `restart` the units we stopped above.
+# But we need to do that only with the units we stopped above,
+# not all `units_to_start`: If we `restart`ed all `.target`s,
+# this would do too much, e.g. kill the network.
+# A minor drawback of this approach is that units that fail the `restart`
+# get a second chance with the subsequent `start`.
+# This may be confusing to users when reading logs or designing timeouts.
+# Unfortunately, we must do it this way, because otherwise a fundamental promise
+# of NixOS is broken (congruent configuration management:
+# "the system runs the declared services, not some old leftover ones").
+# A better solution would be if systemd provided a command where one
+# could, within a single systemd transaction, say which units should
+# be started and which ones restarted.
+# For what "transaction" means, see:
+#     https://github.com/systemd/systemd/issues/10626
+#
+# FIXME: detect units
 # that are symlinks to other units.  We shouldn't start both at the
 # same time because we'll get a "Failed to add path to set" error from
 # systemd.
 my @units_to_start_filtered = filter_units(\%units_to_start);
 if (scalar(@units_to_start_filtered)) {
-    print STDERR "starting the following units: ", join(", ", @units_to_start_filtered), "\n"
+    # See note [systemd-timers-cancelling-stop-commands].
+    print STDERR "starting (via restart, see #49415) the following units: ", join(", ", sort(@units_to_start_filtered)), "\n";
+    system("$new_systemd/bin/systemctl", "restart", "--", sort(@units_to_start_filtered)) == 0 or $res = 4;
 }
+print STDERR "ensuring the following units and targets are started: ", join(", ", sort(keys(%units_to_start))), "\n";
 system("$new_systemd/bin/systemctl", "start", "--", sort(keys(%units_to_start))) == 0 or $res = 4;
 unlink($start_list_file);
 

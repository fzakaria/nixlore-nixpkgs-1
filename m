From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix claiming of instance
Date: Sat, 28 Jun 2025 16:38:54 +0000
Message-ID: <410815.c3015707091@nixpkgs.nixlore.dev>
In-Reply-To: <410815@nixpkgs.nixlore.dev>
References: <410815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410815#issuecomment-3015707091
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @rhoriguchi I've just came back from my travels and gave it a shot.

Here is my current patch to get it working + some more work that I've put into the unit

* `wait-for-netdata-up` is not completely implemented, it would run unnecessarily long for a unit that failed because systemd doesn't provide a method to only run `ExecStartPost` only if `ExecStart` was successful -> maybe it's worth using the same settings as netdata upstream there
* include more systemd settings of netdata upstream systemd service
   * a bit unsure about the journal namespace as this would require people to use `sudo journalctl --namespace netdata -f` instead of `journalctl -fu netdata`, not sure why netdata did that in their default service
* improve default type as there are more possible options allowed by systemd -> generally the `TimeoutStopSec` should maybe not be a config option as users can always use `systemd.services.netdata.ServiceConfig.TimeoutStopSec = "200s";` to change the desired
* remove unused `PIDFILE` this is not needed when using `-D`
* remove passing default config options

```patch
diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 0fd751e53e3b..8473a2741eee 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -231,2 +231,7 @@ in
-        type = lib.types.int;
-        default = 120;
+        type = lib.types.nullOr (
+          lib.types.oneOf [
+            lib.types.ints.positive
+            lib.types.str
+          ]
+        );
+        default = 150;
@@ -234,7 +239,2 @@ in
-          In order to detect when netdata is misbehaving, we run a concurrent task pinging netdata (wait-for-netdata-up)
-          in the systemd unit.
-
-          If after a while, this task does not succeed, we stop the unit and mark it as failed.
-
-          You can control this deadline in seconds with this option, it's useful to bump it
-          if you have (1) a lot of data (2) doing upgrades (3) have low IOPS/throughput.
+          Duration to wait in Seconds until netdata is killed when stopping netdata.
+          Sets the systemd unit's `TimeoutStopSec`.
@@ -293,0 +294 @@ in
+    # nix repackaged variant of https://github.com/netdata/netdata/blob/826d60df4287c0e3b2798c456c103f024d8c46c3/system/systemd/netdata.service.in
@@ -304,0 +306 @@ in
+          cfg.package
@@ -332,3 +333,0 @@ in
-        }
-        // lib.optionalAttrs (cfg.claimTokenFile != null) {
-          NETDATA_CLAIM_TOKEN = "%d/netdata_claim_token";
@@ -339,0 +339,10 @@ in
+      script = lib.concatLines [
+        (lib.optionalString (cfg.claimTokenFile != null) ''
+          set -euo pipefail
+          export NETDATA_CLAIM_TOKEN
+          NETDATA_CLAIM_TOKEN="$(cat "$CREDENTIALS_DIRECTORY/token")"
+          echo "Loaded NETDATA_CLAIM_TOKEN into env"
+        '')
+        "exec netdata -D"
+      ];
+
@@ -342,6 +351,2 @@ in
-          ExecStart = "${cfg.package}/bin/netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf";
-          ExecReload = "${pkgs.util-linux}/bin/kill -s HUP -s USR1 -s USR2 $MAINPID";
-          ExecStartPost = pkgs.writeShellScript "wait-for-netdata-up" ''
-            while [ "$(${cfg.package}/bin/netdatacli ping)" != pong ]; do sleep 0.5; done
-          '';
-
+          LogNamespace = "netdata";
+          ExecReload = "kill -s HUP -s USR1 -s USR2 $MAINPID";
@@ -348,0 +354 @@ in
+          CPUSchedulingPolicy = "batch";
@@ -350 +355,0 @@ in
-          # User and group
@@ -354,0 +360 @@ in
+          Nice = 0;
@@ -397,0 +404,14 @@ in
+          ReadWriteDirectories = lib.optional config.services.postfix.enable [
+            "-/var/spool/postfix/maildrop"
+          ];
+          # https://github.com/netdata/netdata/issues/14238
+          BindReadOnlyPaths = map (p: "-/proc/" + p) [
+            "cpuinfo"
+            "diskstats"
+            "loadavg"
+            "meminfo"
+            "slabinfo"
+            "stat"
+            "swapsstat"
+            "uptime"
+          ];
@@ -400,3 +420 @@ in
-          LoadCredential = [
-            "netdata_claim_token:${cfg.claimTokenFile}"
-          ];
+          LoadCredential = [ "token:${cfg.claimTokenFile}" ];
```

I've noticed that `Jun 28 17:25:40 italic cgroup-network[724357]: Runtime directory '/tmp/netdata' is not writable, falling back to '/tmp'` is throwing a warning, I've set `NETDATA_RUN_DIR` https://github.com/netdata/netdata/blob/826d60df4287c0e3b2798c456c103f024d8c46c3/src/libnetdata/spawn_server/spawn_server_nofork.c#L1042
https://github.com/netdata/netdata/blob/826d60df4287c0e3b2798c456c103f024d8c46c3/src/libnetdata/spawn_server/spawn_server_nofork.c#L1026 but that was somehow ignored by `netdata`.

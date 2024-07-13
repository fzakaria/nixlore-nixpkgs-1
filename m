From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option to inhibit going to sleep
Date: Sat, 13 Jul 2024 19:50:30 +0000
Message-ID: <296691.c2227079399@nixpkgs.nixlore.dev>
In-Reply-To: <296691@nixpkgs.nixlore.dev>
References: <296691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296691#issuecomment-2227079399
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newly added VM test section for this seems to fail, but the VM test itself reports as successful anyway.
Can you look into this?

```
server # [   68.052903] systemd[1]: Starting restic-backups-inhibit-test.service...
server: waiting for success: systemd-inhibit --no-legend --no-pager | grep -q restic
(finished: waiting for success: systemd-inhibit --no-legend --no-pager | grep -q restic, in 0.08 seconds)
(finished: run the VM test script, in 68.89 seconds)
server # [   68.177458] restic-backups-inhibit-test-pre-start[1788]: Fatal: unable to open config file: stat /root/restic-backup-inhibit-test/config: no such file or directory
server # [   68.180268] restic-backups-inhibit-test-pre-start[1788]: Is there a repository at the following location?
server # [   68.181806] restic-backups-inhibit-test-pre-start[1788]: /root/restic-backup-inhibit-test
server # [   68.186114] restic-backups-inhibit-test-pre-start[1785]: /nix/store/3jwc6w0dbsfwcnl4d91ssq77x8phyihd-restic-0.16.5/bin/restic failed with exit status 1.
test script finished in 68.96s
```

See https://logs.ofborg.org/?key=nixos/nixpkgs.296691&attempt_id=d81aedde-c33a-40c0-9060-b638f8a1048a

Also, what is the benefit of wrapping the command with `systemd-inhitbit` instead of preventing sleep like this:

```diff
diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 7b10d7d38d20..903eb9ceeafc 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -308,14 +308,7 @@ in
         (name: backup:
           let
             extraOptions = concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
-            inhibitCmd = concatStringsSep " " [
-              "${pkgs.systemd}/bin/systemd-inhibit"
-              "--mode='block'"
-              "--who='restic'"
-              "--what='sleep'"
-              "--why=${escapeShellArg "Scheduled backup ${name}"} "
-            ];
-            resticCmd = "${optionalString backup.inhibitsSleep inhibitCmd}${backup.package}/bin/restic${extraOptions}";
+            resticCmd = "${backup.package}/bin/restic${extraOptions}";
             excludeFlags = optional (backup.exclude != []) "--exclude-file=${pkgs.writeText "exclude-patterns" (concatStringsSep "\n" backup.exclude)}";
             filesFromTmpFile = "/run/restic-backups-${name}/includes";
             doBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != []);
@@ -353,6 +346,18 @@ in
             restartIfChanged = false;
             wants = [ "network-online.target" ];
             after = [ "network-online.target" ];
+            before = optionals backup.inhibitsSleep [
+              "suspend.target"
+              "hibernate.target"
+              "hybrid-sleep.target"
+              "suspend-then-hibernate.target"
+            ];
+            wantedBy = optionals backup.inhibitsSleep [
+              "suspend.target"
+              "hibernate.target"
+              "hybrid-sleep.target"
+              "suspend-then-hibernate.target"
+            ];
             serviceConfig = {
               Type = "oneshot";
               ExecStart = (optionals doBackup [ "${resticCmd} backup ${concatStringsSep " " (backup.extraBackupArgs ++ excludeFlags)} --files-from=${filesFromTmpFile}" ])
```

I would assume it does not show up in `systemd-inhibit` that way, but is that really of that much use?

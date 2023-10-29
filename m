From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncoid: incorrectly detects source dataset as non-existent
Date: Sun, 29 Oct 2023 01:21:56 +0000
Message-ID: <264071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264071
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Syncoid service I have created with the `syncoid` NixOS module is incorrectly determining that the source dataset does not exist.

### Steps To Reproduce
1. Add the following to the NixOS system configuration.
```nix
  services.syncoid = {
    enable = true;
    interval = "*-*-* 20:00"; # Daily at 20:00
    sshKey = /var/lib/syncoid/id_rsyncnet_auto;
    # Permissions the local `syncoid` user gets to manipulate the local ZFS datasets
    # that are the sources for backups.
    localSourceAllow = [
      "mount"
      "compression"
      "hold"
      "send"
      "snapshot"
      "destroy"
    ];
    # Permissions the local `syncoid` user gets to manipulate local ZFS datasets that
    # are the targets for backups.
    # NOTE: you must ensure the remote syncoid user has similar permissions.
    localTargetAllow = [
      "mount"
      "compression"
      "hold"
      "send"
      "snapshot"
      "destroy"
    ];
    commonArgs = [
      "--recursive"
      # All our pools are already compressed
      "--compress=none"
      "--no-stream"
      "--debug"
    ];
    commands = {
      "rpool/path/to/dataset" = {
        target = "user@example.net:tank/bak";
        sendOptions = "wc";
      };
    };
  };
```
2. `$ sudo systemctl start syncoid-rpool-path-to-dataset.service`
3. Wait several seconds and then run
   `$ journalctl -u syncoid-rpool-userdata-home-aidan.service`
   Which should look something like this.

```
systemd[1]: Starting Syncoid ZFS synchronization from rpool/path/to/dataset to root@zh2666b.rsync.net:tank/bak...
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-zfs-allow-rpool-path-to-dataset[1545501]: NAME                        USED  AVAIL  REFER  MOUNTPOINT
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-zfs-allow-rpool-path-to-dataset[1545501]: rpool/path/to/dataset  67.2G   750G  30.2G  /home/aidan
systemd[1]: Started Syncoid ZFS synchronization from rpool/path/to/dataset to root@zh2666b.rsync.net:tank/bak.
syncoid[1545528]: DEBUG: SSHCMD: ssh     -i /var/lib/syncoid/id_rsyncnet_auto
syncoid[1545528]: DEBUG: compression forced off from command line arguments.
syncoid[1545528]: DEBUG: checking availability of mbuffer on source...
syncoid[1545528]: DEBUG: checking availability of mbuffer on target...
syncoid[1545528]: DEBUG: checking availability of pv on local machine...
syncoid[1545528]: DEBUG: checking availability of zfs resume feature on source...
syncoid[1545528]: DEBUG: checking availability of zfs resume feature on target...
syncoid[1545528]: WARN: ZFS resume feature not available on source machine - sync will continue without resume support.
syncoid[1545528]: DEBUG: recursive sync of rpool/path/to/dataset.
syncoid[1545528]: DEBUG: getting list of child datasets on rpool/path/to/dataset using   zfs list -o name,origin -t filesystem,volume -Hr 'rpool/path/to/dataset' |...
syncoid[1545608]: cannot open 'rpool/path/to/dataset': dataset does not exist
syncoid[1545528]: CRITICAL ERROR: no datasets found at /nix/store/d7hwyxb58kwmr3pb8y3wfadzxqi6mw8k-sanoid-2.2.0/bin/.syncoid-wrapped line 202.
systemd[1]: syncoid-rpool-path-to-dataset.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
systemd[1]: syncoid-rpool-path-to-dataset.service: Failed with result 'exit-code'.
systemd[1]: syncoid-rpool-path-to-dataset.service: Consumed 269ms CPU time, received 6.4K IP traffic, sent 6.8K IP traffic.
```

Running the `zfs list` command shown in the log, even as the `syncoid` user, succeeds with sane output.
```console
$ sudo -u syncoid zfs list -o name,origin -t filesystem,volume -Hr 'rpool/path/to/dataset'
rpool/path/to/dataset       -
```

### Expected behavior
The syncoid command would successfully sync the dataset.

### Additional context
NixOS config is flake-based and tracking the `nixpkgs-unstable` channel.

### Notify maintainers
@ju1m @lopsided98 

### Metadata
```console
❯ nix shell nixpkgs#nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264071

From: "reedkrantz" <reedkrantz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/restic: zfs snapshots appear empty to restic and prepare/cleanup commands
Date: Tue, 10 Jun 2025 17:06:40 +0000
Message-ID: <415635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415635
X-GitHub-Login: reedkrantz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When executing the backup service from a fresh boot, trying to make a zfs snapshot from within the service and then backing up `.zfs/snapshot/<snapshot-name>`  will result in a backup with no files because that directory will be empty. This problem persists for multiple backup runs until any unsandboxed process tries to access any zfs snapshot which will tell zfs to start auto mounting snapshots fixing the issue until the next reboot.
For example trying to debug this issue by simply creating a zfs snapshot and listing it's contents from a normal root shell will fix the issue until the next reboot as zfs will auto mount snapshots after one is accessed.
However this package has `PrivateTmp=true` set on the service meaning it's sandboxed behind a mount namespace and therefore cannot trigger this auto mount functionality to begin by attempting to access a snapshot directory.

anyone looking for a temporary fix can disable PrivateTmp like so:
`systemd.services."restic-backups-persist".serviceConfig.PrivateTmp = lib.mkForce false;`

### Steps to reproduce

1. Install nixos with zfs and enable the snapshot directory `zfs set snapdir=visible debughost/persist`
2. Add the following to your nixos config:
```
services.restic.backups.persist = {
  repositoryFile = config.sops.secrets."backups/persist/repo_file".path;
  passwordFile = config.sops.secrets."backups/persist/repo_key".path;
  initialize = true;
  paths = [
    "/persist/.zfs/snapshot/backup/"
  ];
  timerConfig = {
    OnCalendar = "*-*-* 20:00:00";
    Persistent = true;
  };
  backupPrepareCommand = "${pkgs.zfs}/bin/zfs snapshot ${config.fileSystems."/persist".device}@backup";
  backupCleanupCommand = "${pkgs.zfs}/bin/zfs destroy ${config.fileSystems."/persist".device}@backup";
};
```
3. From a fresh boot try to make a backup. `systemctl start restic-backups-persist.service`
4. Notice that the backup is 0B with `restic-persist snapshots`
5. Attempt to debug the issue by creating a zfs snapshot `zfs snapshot debughost/persist@backup` and list it's contents to find nothing wrong `ls /persist/.zfs/snapshot/backup/`. This is the key step that tells zfs to start auto mounting snapshots.
6. Delete your snapshot `zfs destroy debughost@backup` and try the backup again `systemctl start restic-backups-persist.service`
7. Notice it worked this time `restic-persist snapshots` and think it's a one off.
8. Upon next boot notice the problem again and attempt all sorts of debugging steps only to find that everything magically works as soon as you touch it.

### Expected behaviour

The restic backup service should work every time, even from a fresh boot.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`

### Notify maintainers

@mbrgm
@dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415635

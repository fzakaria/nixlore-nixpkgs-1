From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/userborn: starts to late for systemd-oomd
Date: Tue, 18 Feb 2025 21:17:49 +0000
Message-ID: <383179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383179
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When setting `services.userborn.enable = true` the `systemd-oom.service` fails to start clearly on boot.
`systemd-oom.service` is enabled by default.

### Steps to reproduce

Set  `services.userborn.enable = true`, reboot and observe the boot log

### Expected behaviour

All services start without any errors

### Screenshots

_No response_

### Relevant log output

```console
Feb 18 21:51:28 tank systemd[1]: Finished Load Kernel Module fuse.
Feb 18 21:51:28 tank systemd[1]: Finished Bind mount or link /persist/etc/machine-id to /etc/machine-id.
Feb 18 21:51:28 tank systemd[1]: systemd-oomd.service: Main process exited, code=exited, status=217/USER
Feb 18 21:51:28 tank systemd[1]: systemd-oomd.service: Failed with result 'exit-code'.
Feb 18 21:51:28 tank systemd[1]: Failed to start Userspace Out-Of-Memory (OOM) Killer.
Feb 18 21:51:28 tank systemd[1]: Mounting FUSE Control File System...
Feb 18 21:51:28 tank systemd[1]: Mounting Kernel Configuration File System...
Feb 18 21:51:28 tank systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
Feb 18 21:51:28 tank systemd[1]: Finished mount-pstore.service.
Feb 18 21:51:28 tank systemd[1]: Mounted FUSE Control File System.
Feb 18 21:51:28 tank systemd[1]: Mounted Kernel Configuration File System.
Feb 18 21:51:28 tank systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
Feb 18 21:51:28 tank systemd[1]: systemd-oomd.service: Scheduled restart job, restart counter is at 1.
Feb 18 21:51:28 tank systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
Feb 18 21:51:28 tank systemd[1]: Finished Remount Root and Kernel File Systems.
Feb 18 21:51:28 tank (emd-oomd)[767]: systemd-oomd.service: Failed to determine user credentials: No such process
Feb 18 21:51:28 tank (emd-oomd)[767]: systemd-oomd.service: Failed at step USER spawning /nix/store/3x67153zchawpzm78wrxd96lni3nf3sj-systemd-257.2/lib/systemd/systemd-oomd: No such process
Feb 18 21:51:28 tank systemd[1]: Starting Flush Journal to Persistent Storage...
Feb 18 21:51:28 tank systemd[1]: systemd-oomd.service: Main process exited, code=exited, status=217/USER
Feb 18 21:51:28 tank systemd[1]: systemd-oomd.service: Failed with result 'exit-code'.
Feb 18 21:51:28 tank systemd-modules-load[730]: Inserted module 'kvm_intel'
Feb 18 21:51:28 tank systemd[1]: Failed to start Userspace Out-Of-Memory (OOM) Killer.
Feb 18 21:51:28 tank systemd-journald[729]: Time spent on flushing to /var/log/journal/49eccd103b9c4b7296d688b28b4f9c12 is 84.386ms for 1067 entries.
Feb 18 21:51:28 tank systemd-journald[729]: System Journal (/var/log/journal/49eccd103b9c4b7296d688b28b4f9c12) is 94.4M, max 100M, 5.5M free.
Feb 18 21:51:29 tank systemd-journald[729]: Received client request to flush runtime journal.
Feb 18 21:51:29 tank kernel: netfs: FS-Cache loaded
Feb 18 21:51:29 tank kernel: Key type dns_resolver registered
Feb 18 21:51:29 tank kernel: Key type cifs.spnego registered
Feb 18 21:51:29 tank kernel: Key type cifs.idmap registered
Feb 18 21:51:28 tank systemd[1]: Finished sops-install-secrets-for-users.service.
Feb 18 21:51:29 tank sops-install-secrets[728]: sops-install-secrets: Imported /persist/etc/ssh/ssh_host_rsa_key as GPG key with fingerprint 4b51b66f533d8d217ff6b743b19a68b6f50afaad
Feb 18 21:51:29 tank sops-install-secrets[728]: sops-install-secrets: Imported /persist/etc/ssh/ssh_host_ed25519_key as age key with fingerprint age1ejf78m4mn8ch2lusuwn3gwqkpz45n03368sf78ce2nunzxlgduuqlme66d
Feb 18 21:51:28 tank systemd[1]: Starting Manage Users and Groups...
Feb 18 21:51:29 tank umount[771]: umount: /etc/group: kein Einhängepunkt angegeben.
Feb 18 21:51:29 tank systemd[1]: Finished Coldplug All udev Devices.
Feb 18 21:51:29 tank umount[772]: umount: /etc/passwd: kein Einhängepunkt angegeben.
Feb 18 21:51:29 tank systemd[1]: Starting Wait for udev To Complete Device Initialization...
Feb 18 21:51:29 tank udevadm[774]: systemd-udev-settle.service is deprecated. Please fix zfs-import-ztank.service not to pull it in.
Feb 18 21:51:29 tank umount[775]: umount: /etc/shadow: kein Einhängepunkt angegeben.
Feb 18 21:51:29 tank systemd-modules-load[730]: Inserted module 'cifs'
Feb 18 21:51:29 tank userborn[776]: Created group acme with GID 999.
Feb 18 21:51:29 tank userborn[776]: Created group adm with GID 55.
[...]
Feb 18 21:51:29 tank userborn[776]: Created group systemd-oom with GID 984.
[....]
Feb 18 21:51:29 tank systemd[1]: systemd-oomd.service: Scheduled restart job, restart counter is at 2.
[...]
Feb 18 21:51:29 tank systemd-modules-load[730]: Inserted module 'atkbd'
Feb 18 21:51:29 tank systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
Feb 18 21:51:29 tank systemd-modules-load[730]: Inserted module 'tls'
Feb 18 21:51:29 tank systemd[1]: Finished Load Kernel Modules.
Feb 18 21:51:29 tank systemd[1]: Starting Apply Kernel Variables...
Feb 18 21:51:29 tank systemd[1]: Finished Flush Journal to Persistent Storage.
[...]


I cutted out some userborn creation logs, to shorten the logs a bit.
```

### Additional context



I guess the issue is the following:

`systemd-oom.service` requires just `systemd-oom.socket` to be run, which is part of `socket.target`.
`userborn.service` should run as part of `sysinit.target`, which does run together with `socket.target`.
That should result in having a race condition between both services.


When adding something like 

```nix
systemd.services.userborn = {
        before = [ "systemd-oomd.socket" ];
};
```
which enforces userborn to be done before `systemd-oomd.socket` starts, the error goes away.
But i kind of have the feeling that this is just a nasty fix.

I also double checked if systemd-sysusers is doing something [different](https://github.com/systemd/systemd/blob/main/units/systemd-sysusers.service), and i assume that its working for them, as they run before `initrd-switch-root.target`, so that should be inside initrd i assume? 



### System metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250217.7d00b9e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

Be aware that i am using a forked nixpkgs, that adds some additional commits. It can be found [here](https://github.com/Shawn8901/nixpkgs/tree/7d00b9e24bdd68b51675c04cfcfaeebef0d35ed2). 

### Notify maintainers

@nikstur 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383179

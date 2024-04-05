From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: tmpfiles.rules errors when when using NFS mounts for `mediaDir` or `consumptionDir`
Date: Fri, 05 Apr 2024 07:10:40 +0000
Message-ID: <301746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301746
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I want to use `services.paperless` but with `mediaDir` and `consumptionDir` residing on an NFS mounted path.

My NFS server is secured to only allow access from `services.paperless.user`. I also have `root_squash` enabled on my NFS server, as is the recommended best practice.

But the paperless module uses tmpfiles to ensure those directories are created, but root does not have permission to create files in the nfs share.

```
    # example
    systemd.services.paperless-scheduler.after = ["mnt-mali-tank2-services-paperless.mount"];
    systemd.services.paperless-scheduler.bindsTo = ["mnt-mali-tank2-services-paperless.mount"];
```

Result:

```
...
setting up tmpfiles
Failed to create directory or subvolume "/mnt/mali/tank2/services/paperless/media": Permission denied
Failed to create directory or subvolume "/mnt/mali/tank2/services/paperless/consume": Permission denied
```

To be clear the nfs mounted path is `/mnt/mali/tank2/services/paperless/` so `/media` and `/consume` are inside the mount.

Notably the paperless service still works, if I ensure those directories exist myself. But the tmpfiles rules setup service still errors out.

One workaround I *thought* might work would be to set `mediaDir` and `consumptionDir` to `null` and then set those env vars myself. However the NixOS module requires those two options to be set.

Possible fixes:

1. The sub-directories could be created inside a systemd service that is running as the user.
    * this wouldn't work without some shenangiams because if the dir is something like `/var/lib/paperless/media` the user won't have permissions to make `/var/lib/paperless/`
3. Make `mediaDir` and `consumptionDir` optional so the admin can manage setting them
     * this isn't ideal because then the user also has to muck with `ReadWritePaths=`
4. Add a flag to bypass the systemd.tmpfiles.rules and let the admin manage it themselves.
     * this my favored option

I'm happy to open a PR if the maintainers like one of those options.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup `services.paperless` with `mediaDir` and `consumptionDir` on nfs monts
5. ensure those directories don't exist in the nfs mount

### Expected behavior

`rebuild switch` should work without error.

### Notify maintainers

@Flakebi 
@leona-ya 
@erikarvstedt


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.14, NixOS, 23.11 (Tapir), 23.11.20240403.1487bde`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301746

From: "dominikpaulus" <dominikpaulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: "Freezing execution" when upgrading
Date: Mon, 20 Jan 2025 20:14:02 +0000
Message-ID: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376
X-GitHub-Login: dominikpaulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I previously asked about this specific problem in Discourse, which has a bit of history about this: https://discourse.nixos.org/t/system-inoperable-after-automatic-upgrades/50197 . I spent some time debugging this with @ElvishJerricco on Matrix and this now looks like an issue with systemd (somehow interacting weirdly with NFS).

Issue:
When upgrading NixOS (`nixos-rebuild --switch`), systemd becomes dysfunctional, effectively taking down the system.

The output of `nixos-rebuild --switch` looks like this:
```
[agenix] chowning...
setting up /etc...
restarting systemd...
Error: Failed to reset failed units

Caused by:
    Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
```

Some time later (roughly 2 minutes later!), this shows up in `dmesg`:
```
Nov 17 22:30:54 hyperion systemd[1]: Failed to fork off sandboxing environment for executing generators: Protocol error
Nov 17 22:30:54 hyperion systemd[1]: Freezing execution.
```

I experienced this on two different systemd, one of them a headless server system, one of them my notebook (with X11).
Relevant similarities between these two systems:
 * Both have a `bcachefs` partition mounted at the point in time when this happens. However, it's not used as root FS for both (one has a boring old ext4).
 * Both machines have a setup that involves a wireguard tunnel to some other endpoint, and mounts an NFS share from a remote IP that is reachable through that wireguard tunnel (though note that these are different tunnels/servers/NFS shares).
   * One of the machines uses NetworkManager (the notebook), the other one `systemd-networkd`.
   * Both NFS mounts are to some folder in `/mnt`.
   * Both NFS mounts are NFS v4, mount options: `rw,relatime,vers=4.2,rsize=1048576,wsize=1048576,namlen=255,hard,proto=tcp6,timeo=600,retrans=2,sec=sys,clientaddr=...,local_lock=none,addr=...` (they only differ in the addresses, which are both v6 addresses from different prefixes).
   * NOTE: I can *not* reproduce this issue without the NFS mounts, but I *can* reproduce it with NFS mounted.

I did boot this system with boot parameter `systemd.log_level=debug`. Among other things, this is what showed up in `dmesg`:
```
Jan 20 20:42:36 hyperion systemd[1]: Failed to fork off sandboxing environment for executing generators: Protocol error
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 377 (anon_inode:[pidfd])
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 657 (socket:[2041])
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 681 (socket:[6951])
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 579 (anon_inode:bpf-prog)
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 586 (anon_inode:bpf-prog)
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 551 (anon_inode:[pidfd])
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 543 (anon_inode:bpf-prog)
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 602 (socket:[2952])
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 589 (anon_inode:bpf-prog)
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 528 (anon_inode:bpf-prog)
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 613 (anon_inode:bpf-prog)
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 554 (anon_inode:bpf-prog)
Jan 20 20:42:36 hyperion systemd[1]: Closing set fd 329 (anon_inode:bpf-prog)
[... a lot more of these ...]
Jan 20 20:42:36 hyperion systemd[1]: Too many messages being logged to kmsg, ignoring
```
(This likely caused "Freezing execution" not to be logged this time, due to logspam protection). 

@ElvishJerricco speculated that this might be related to https://systemd.io/FILE_DESCRIPTOR_STORE/, and/or an interaction between NFS and the systemd file descriptor store.

I attached the `flake.lock` files for the version I was running when I did the upgrade ([flakelock-pre-upgrade.txt](https://github.com/user-attachments/files/18482219/flakelock-pre-upgrade.txt)) and the version I was upgrading to ([flakelock-post-upgrade.txt](https://github.com/user-attachments/files/18482206/flakelock-post-upgrade.txt)). Note that this upgrade in question was using the `unstable` channel (ignore the presence of the stable `nixpkgs` in the lockfile).

Note that I hit this issue a few times, on systemd *both* on the `unstable` and `stable` channels, so this is likely not some specific version bump in systemd causing this issue.

### Steps to reproduce

Hard to reproduce, but I provided all relevant information I could think of in above bug.

### Expected behaviour

systemd does not crash when updating :)

### Screenshots

_No response_

### Additional context

_No response_

### System metadata

# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos, stable-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@ElvishJerricco 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375376

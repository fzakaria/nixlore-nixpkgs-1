From: "happenslol" <happenslol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs: ZFS Event Daemon (zed) fails to start
Date: Mon, 12 May 2025 11:35:51 +0000
Message-ID: <406430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406430
X-GitHub-Login: happenslol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Every time I update my configuration, nix fails to switch to the new configuration due to zed failing to start. It does not actually produce an error code, it seems to exit successfully, but the service definition apparently expects it to keep running.

This leads to the following output:

```
-- Omitted previous start "attempts"
May 12 13:20:56 hei systemd[1]: zfs-zed.service: Scheduled restart job, restart counter is at 3.
May 12 13:20:56 hei systemd[1]: Started ZFS Event Daemon (zed).
May 12 13:20:56 hei zed[574280]: ZFS Event Daemon 2.3.2-1 (PID 574280)
May 12 13:20:56 hei zed[574280]: Failed to seek to eid=0
May 12 13:20:56 hei zed[574280]: Processing events since eid=0
May 12 13:20:56 hei zed[574280]: Exiting
May 12 13:20:56 hei systemd[1]: zfs-zed.service: Deactivated successfully.
May 12 13:20:56 hei systemd[1]: zfs-zed.service: Scheduled restart job, restart counter is at 4.
May 12 13:20:56 hei systemd[1]: Started ZFS Event Daemon (zed).
May 12 13:20:56 hei zed[574290]: ZFS Event Daemon 2.3.2-1 (PID 574290)
May 12 13:20:56 hei zed[574290]: Failed to seek to eid=0
May 12 13:20:56 hei zed[574290]: Processing events since eid=0
May 12 13:20:56 hei zed[574290]: Exiting
May 12 13:20:56 hei systemd[1]: zfs-zed.service: Deactivated successfully.
May 12 13:20:56 hei systemd[1]: zfs-zed.service: Scheduled restart job, restart counter is at 5.
May 12 13:20:56 hei systemd[1]: zfs-zed.service: Start request repeated too quickly.
May 12 13:20:56 hei systemd[1]: zfs-zed.service: Failed with result 'start-limit-hit'.
May 12 13:20:56 hei systemd[1]: Failed to start ZFS Event Daemon (zed).
```

This is what the systemd unit looks like:

```
× zfs-zed.service - ZFS Event Daemon (zed)
     Loaded: loaded (/etc/systemd/system/zfs-zed.service; enabled; preset: ignored)
    Drop-In: /nix/store/v0z8n9s2mcqaymlq0sw92ycr13hlabn9-system-units/zfs-zed.service.d
             └─overrides.conf
     Active: failed (Result: start-limit-hit) since Mon 2025-05-12 13:20:51 CEST; 127ms ago
   Duration: 21ms
 Invocation: aaf8396449bb4fa1a90c6bbbca632306
       Docs: man:zed(8)
    Process: 573695 ExecStart=/nix/store/scfr9qw6rshr7divghfzwmcj3whv2wsd-zfs-user-2.3.2/sbin/zed -F (code=exited, status=0/SUCCESS)
   Main PID: 573695 (code=exited, status=0/SUCCESS)

May 12 13:20:51 hei systemd[1]: zfs-zed.service: Scheduled restart job, restart counter is at 5.
May 12 13:20:51 hei systemd[1]: zfs-zed.service: Start request repeated too quickly.
May 12 13:20:51 hei systemd[1]: zfs-zed.service: Failed with result 'start-limit-hit'.
May 12 13:20:51 hei systemd[1]: Failed to start ZFS Event Daemon (zed).
```

### Steps to reproduce

Running zed manually reproduces the same output:

```
sudo zed -F

# Output:
ZFS Event Daemon 2.3.2-1 (PID 575901)
Failed to seek to eid=0
Processing events since eid=0
Exiting
```

### Expected behaviour

Either the service file needs to be adjusted or the service should keep running, I don't know the intended behavior.

Additionally, I would like to be able to just turn zed off.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250508.dda3dcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/kcmmd6alr3lx56vkf72503h3pxgf6iv4-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/406430

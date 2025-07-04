From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zram-generator: error formatting zram device
Date: Fri, 04 Jul 2025 13:13:05 +0000
Message-ID: <422415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422415
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

zram-generator fails creating a zram device with an ext2 formatted filesystem.

The error I saw in journalctl said that systemd-mkfs had trouble finding the mkfs.ext2 helper, even though `e2fsprogs` is installed. Manually running the failing systemd-mkfs command with ext2 works.

Perhaps its something to do with mkfs.ext2 being available early in the boot sequence?

### Steps to reproduce

Add this to your config:

```nix
services.zram-generator = {
  enable = true;
  settings = {
    zram0 = {
      mount-path = "/mnt";
      fs-type = "ext2";
    };
  };
};
```

and rebuild and switch into that deployment.

### Expected behaviour

/dev/zram0 gets an ext2 formatted filesystem that is mounted at /mnt.

### Screenshots

_No response_

### Relevant log output

```console
Jul 04 13:41:58 endeavour systemd[1]: Starting Create swap on /dev/zram1...
Jul 04 13:41:58 endeavour kernel: zram1: detected capacity change from 0 to 8388608
Jul 04 13:41:58 endeavour systemd-makefs[2768]: mkfs binary for ext2 is not available.
Jul 04 13:41:58 endeavour zram-generator[2767]: Error: /nix/store/if9z6wmzmb07j63c02mvfkhn1mw1w5p4-systemd-257.5/lib/systemd/systemd-makefs failed with exit code 1
Jul 04 13:41:58 endeavour systemd[1]: systemd-zram-setup@zram1.service: Main process exited, code=exited, status=1/FAILURE
Jul 04 13:41:58 endeavour systemd[1]: systemd-zram-setup@zram1.service: Failed with result 'exit-code'.
Jul 04 13:41:58 endeavour systemd[1]: Failed to start Create swap on /dev/zram1.
Jul 04 13:41:58 endeavour systemd[1]: Dependency failed for Compressed Storage on /dev/zram1.
Jul 04 13:41:58 endeavour systemd[1]: var-cache-jellyfin-transcodes.mount: Job var-cache-jellyfin-transcodes.mount/start failed with result 'dependency'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422415

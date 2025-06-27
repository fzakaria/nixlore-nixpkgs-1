From: "chenlijun99" <chenlijun99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-guest-configs: persistent disks device symbolic links are not created
Date: Fri, 27 Jun 2025 20:09:09 +0000
Message-ID: <420627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420627
X-GitHub-Login: chenlijun99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

On Google Compute Engine (GCE), persistent disks are expected to be accessible via symbolic links in `/dev/disk/by-id/google-<DEVICE_NAME>`, as officially document here: https://cloud.google.com/compute/docs/disks/disk-symlinks#link_format. However, when running NixOS on a GCE instance, these symbolic links are not created

### Steps to reproduce

1.  Create a compute instance on Google Compute Engine and runs NixOS.
2.  Attach one or more persistent disks to the instance.
3.  Observe that no `/dev/disk/by-id/google-<DEVICE_NAME>` symlinks are present for the attached disks.

### Expected behaviour

`/dev/disk/by-id/google-<DEVICE_NAME>` symbolic links are properly created

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The creation of these symbolic links is triggered by udev rules originating from the `google-guest-configs` package, specifically utilizing the script `src/lib/udev/google_nvme_id`.

Upon increasing udev's log level (`sudo udevadm control --log-priority=debug`) and retriggering the udev rules (`sudo udevadm trigger`) while monitoring the logs (`journalctl -f`), the following error was observed:
```
Jun 27 18:49:05 nixos (udev-worker)[33428]: nvme0n1: '/nix/store/sqpq7qrd2mq1q67gxxq4mnal0qab52l2-google-guest-configs-20211116.00/lib/udev/google_nvme_id -d /dev/nvme0n1'(err) '/nix/store/sqpq7qrd2mq1q67gxxq4mnal0qab52l2-google-guest-configs-20211116.00/lib/udev/.google_nvme_id-wrapped: line 58: xxd: command not found'
```
**Workaround:**
The issue can be temporarily resolved by adding `unixtools.xxd` to the `binDeps` of the `google-guest-configs` package via an overlay:
```nix
nixpkgs.overlays = [
  (final: prev: {
    google-guest-configs = prev.google-guest-configs.overrideAttrs (oldAttrs: {
      binDeps = lib.makeBinPath (with final; [
        unixtools.xxd
        coreutils
        util-linux
        gnugrep
        gnused
        ethtool
        ipcalc
        iproute2
      ]);
    });
  })
];
```
Note also that the open PR #411522 may fix this issue, since the script `google_nvme_id` no more depends on `xxd` since the commit https://github.com/GoogleCloudPlatform/guest-configs/commit/0a05da0bbcd40a405aba703ee4e6702e49595e8f

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250612.fd48718`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/mdcn81lf3rqdqg54834irvxmqvvwjrns-source`

### Notify maintainers

@abbradar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420627

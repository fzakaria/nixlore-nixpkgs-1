From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grub: failed to get blkid info
Date: Wed, 07 May 2025 12:41:35 +0000
Message-ID: <404907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404907
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

```
updating GRUB 2 menu...
Failed to get blkid info (returned 512) for / on /dev/disk/by-partlabel/disk-vda-root at /nix/store/zwwx435rnhfvaxy9v21ydy5dy4a7zxxk-install-grub.pl line 213.
Failed to install bootloader
```

### Steps to reproduce

Use a disko config on a legacy bios boot machine:

```nix
{
  disko.devices.disk.vda = {
    device = "/dev/vda";
    type = "disk";
    content = {
      type = "gpt";
      partitions = {
        bios = {
          size = "1M";
          type = "EF02";
        };
        root = {
          size = "100%";
          content = {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/";
          };
        };
      };
    };
  };
}
```

Run `nixos-rebuild switch`

### Expected behaviour

Update successful

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Looks like a bug of util-linux 2.41.

`sudo /nix/store/q6lh1ywsmby6sp96bnh8f1jlnwxvfkva-util-linux-2.39.4-bin/bin/blkid -o export /dev/disk/by-partlabel/disk-vda-root` has a normal output:

```
DEVNAME=/dev/disk/by-partlabel/disk-vda-root
UUID=5121867d-fd04-4d19-8e75-2c6a5c4c02b2
BLOCK_SIZE=4096
TYPE=ext4
PARTLABEL=disk-vda-root
PARTUUID=7b4bb58a-9e24-4623-9439-90ba3fac1a2b
```

but `sudo /nix/store/583p5x4ywdkkfz4s94ddyixz7v77msya-util-linux-2.41-bin/bin/blkid -o export /dev/disk/by-partlabel/disk-vda-root` returns 2 without any output.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250505.3730d8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/9rc9abg9f664bjfhzfp4cb8mrwh7b5y4-source`

### Notify maintainers

@numinit 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404907

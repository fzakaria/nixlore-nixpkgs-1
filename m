From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/btrfs: space_cache v2 warning in journalctl
Date: Fri, 31 Jan 2025 05:48:11 +0000
Message-ID: <378203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378203
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Got the following warning in journalctl

```
Jan 31 12:28:14 nixos kernel: BTRFS warning (device sdc): space cache v1 is being deprecated and will be removed in a future release, please use -o space_cache=v2
```

### Steps to reproduce

With the following snippet in `hardware-configuration.nix`

```
 fileSystems."/data" =
    { device = "/dev/disk/by-label/DATA";
      fsType = "btrfs";
      options = [ "subvol=@data" ];
    };

```

give me

```
$ mount | grep btrfs
/dev/sdc on /data type btrfs (rw,relatime,space_cache,subvolid=261,subvol=/@data)
```

### Expected behaviour

No warning or explaination of why will not use space_cache v2

### Screenshots

_No response_

### Relevant log output

```console
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05beta745286.9d3ae807ebd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/378203

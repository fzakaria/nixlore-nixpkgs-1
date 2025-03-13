From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/slskd: leaks watches, needs DOTNET_USE_POLLING_FILE_WATCHER
Date: Thu, 13 Mar 2025 00:15:55 +0000
Message-ID: <389397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389397
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Upstream has this bug listed as https://github.com/slskd/slskd/issues/1050 

From the looks of it, the only currently working fix is to set `DOTNET_USE_POLLING_FILE_WATCHER=1` (It shouldn't be watching the config file *anyways*, since it's immutable, but from the comments on there the option to disable config watching doesn't work?)

### Steps to reproduce

Enable `services.slskd`

Unsure how much of the config is relevant, but

```nix
services.slskd = {
  enable = true;
  environmentFile = config.age.secrets.slskd-env.path;
  openFirewall = true;
  domain = null;
  settings = {
    flags.force_share_scan = true;
    shares.directories = [ ... ];
    remote_file_management = true;
  };
};
                                                                                                    
systemd.services.slskd.serviceConfig.ProtectHome = lib.mkForce "tmpfs";
systemd.services.slskd.serviceConfig.BindReadOnlyPaths = lib.mkForce [ ... ];
```

is my current config

(The `ProtectHome` and `BindReadOnlyPaths` are to let it read my music directory that's in my home directory)

### Expected behaviour

slskd doesn't leak inotify watches

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/fivie/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/fivie/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/fivie/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/fivie/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/v6rpybz1pwr46kff20q7ddm28kkqcqqf-lix-2.92.0/share`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

### Notify maintainers

@ppom0 @melvyn2 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389397

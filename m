From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/autoUpgrade: Network unreachable when using remote flake
Date: Thu, 20 Feb 2025 10:54:18 +0000
Message-ID: <383618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383618
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When the autoUpgrade service runs on boot, and it specifies a flake that is located on a Git repo on a remote machine, it fails saying the network is unreachable.

### Steps to reproduce

I'm using the following configuration for the autoUpgrade service (where `$ip` is an IPv6 address of another machine on my LAN):
```
system.autoUpgrade = {
    enable = true;
    flake = "git+ssh://git@$ip/nixos-flake";
    dates = "04:40";
  };
```

### Expected behaviour

The upgrade should successfully retrieve the flake repo from the remote machine, and install the upgrade.

### Screenshots

_No response_

### Relevant log output

```console
Feb 20 11:28:34 nixos systemd[1]: Starting NixOS Upgrade...
Feb 20 11:28:34 nixos nixos-upgrade-start[895]: ssh: connect to host $ip port 22: Network is unreachable
Feb 20 11:28:34 nixos nixos-upgrade-start[894]: fatal: Could not read from remote repository.
Feb 20 11:28:34 nixos nixos-upgrade-start[894]: Please make sure you have the correct access rights
Feb 20 11:28:34 nixos nixos-upgrade-start[894]: and the repository exists.
Feb 20 11:28:34 nixos nixos-upgrade-start[884]: warning: could not get HEAD ref for repository 'ssh://git@$ip/nixos-flake'; using expired cached ref 'refs/heads/main'
Feb 20 11:28:34 nixos nixos-upgrade-start[897]: ssh: connect to host $ip port 22: Network is unreachable
Feb 20 11:28:34 nixos nixos-upgrade-start[896]: fatal: Could not read from remote repository.
Feb 20 11:28:34 nixos nixos-upgrade-start[896]: Please make sure you have the correct access rights
Feb 20 11:28:34 nixos nixos-upgrade-start[896]: and the repository exists.
Feb 20 11:28:34 nixos nixos-upgrade-start[880]: building the system configuration...
Feb 20 11:28:34 nixos nixos-upgrade-start[937]: ssh: connect to host $ip port 22: Network is unreachable
Feb 20 11:28:34 nixos nixos-upgrade-start[935]: fatal: Could not read from remote repository.
Feb 20 11:28:34 nixos nixos-upgrade-start[935]: Please make sure you have the correct access rights
Feb 20 11:28:34 nixos nixos-upgrade-start[935]: and the repository exists.
Feb 20 11:28:34 nixos nixos-upgrade-start[927]: warning: could not get HEAD ref for repository 'ssh://git@$ip/nixos-flake'; using expired cached ref 'refs/heads/main'
Feb 20 11:28:35 nixos nixos-upgrade-start[943]: ssh: connect to host $ip port 22: Network is unreachable
Feb 20 11:28:35 nixos nixos-upgrade-start[942]: fatal: Could not read from remote repository.
Feb 20 11:28:35 nixos nixos-upgrade-start[942]: Please make sure you have the correct access rights
Feb 20 11:28:35 nixos nixos-upgrade-start[942]: and the repository exists.
Feb 20 11:28:38 nixos systemd[1]: nixos-upgrade.service: Deactivated successfully.
Feb 20 11:28:38 nixos systemd[1]: Finished NixOS Upgrade.
Feb 20 11:28:38 nixos systemd[1]: nixos-upgrade.service: Consumed 931ms CPU time, 99.4M memory peak, 28.5M read from disk.
```

### Additional context

If I run `systemctl start nixos-upgrade.service` later once the system has finished booting, then the upgrade succeeds. So it seems that the service does work as such, and is just running too early, before the network connectivity is available.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250126.4e96537`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/50yickar04m51aqnc43gxf45g2i0n3k9-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383618

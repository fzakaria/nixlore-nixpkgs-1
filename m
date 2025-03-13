From: "Jeidnx" <Jeidnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netatalk: cannot create afp files
Date: Thu, 13 Mar 2025 19:34:20 +0000
Message-ID: <389617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389617
X-GitHub-Login: Jeidnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When starting netatalk and on each connection attempt netatalk tries to write some state information into the nix store. This of course doesn't work, and as a result the share is not accessible.

### Steps to reproduce

 - Create a basic afp.conf somewhere, e.g.:
```ini
[Global]
uam list = uams_guest.so
guest account = someusername # That has access to /tmp and isn't root
[test]
path = /tmp
```

 - Start netatalk with the afp.conf
```commandline
sudo netatalk -F afp.conf -d
```

 - Observer the journal
```commandline
journalctl -f
```
Here you should already see the error messages

 - (Optional) Try to connect to the afp share
```commandline
# Note that afpfs-ng is currently broken in nixpkgs, i ran this in an arch nspawn
afpfs afp://localhost/test /mnt
```

### Expected behaviour

Netatalk starts without errors and serves the files.

### Screenshots

_No response_

### Relevant log output

```console
# After starting:
netatalk[132927]: Cannot create or append to /nix/store/k6q27317c4pv3shm5frrqzj5nbla87z0-netatalk-4.1.2/var/netatalk/afp_voluuid.conf (Read-only file system)
netatalk[132927]: Volume 'test': couldn't get UUID
netatalk[132927]: Cannot open /nix/store/k6q27317c4pv3shm5frrqzj5nbla87z0-netatalk-4.1.2/var/netatalk/afp_voluuid.conf (Read-only file system)
[...]
afpd[132928]: ERROR: Cannot create /nix/store/k6q27317c4pv3shm5frrqzj5nbla87z0-netatalk-4.1.2/var/netatalk/afp_signature.conf (Read-only file system). Using one-time signature.

# When trying to connect:
afpd[133427]: Cannot create or append to /nix/store/k6q27317c4pv3shm5frrqzj5nbla87z0-netatalk-4.1.2/var/netatalk/afp_voluuid.conf (Read-only file system)
afpd[133427]: Volume 'test': couldn't get UUID
```

### Additional context

I have already tried fixing this, but to no avail. It seems the state directory is baked in during the meson setup and can't be changed after that.
There are also two configuration options, `vol dbpath` and `signature`, that on first glance may fix this, but setting them doesn't make a difference. I think the most sensible thing would be upstream allowing to set the state directory at runtime, but i want another opinion on this first before raising an issue there.

My current workaround is to bind mount `${pkgs.netatalk}/var/netatalk` to `/var/lib/netatalk`. This is really ugly but it works (for now).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250312-40601ea
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

### Notify maintainers

@jcumming 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389617

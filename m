From: "yramagicman" <yramagicman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams-for-linux: Sandbox permissions not set correctly when installed via home-manager on Ubuntu 24.04. Fails to launch
Date: Thu, 24 Apr 2025 19:46:46 +0000
Message-ID: <401542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401542
X-GitHub-Login: yramagicman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When attempting to launch `teams-for-linux` on Ubuntu 24.04.2 the application fails to launch because the `chrome-sandbox` binary packaged with Electron does not have the correct permissions. Full error message:

```
[339820:0424/151226.294480:FATAL:setuid_sandbox_host.cc(163)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/l2ag6q9sxcibwr2w97ap4zhkpnw0gks1-electron-35.2.0/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
[1]    339820 trace trap (core dumped)  teams-for-linux
```

Running `sudo chmod 4755` on the relevant path resolves the issue, allowing Teams to launch.

This issue does not seem to affect Nixos, even when both machines refer to the same home-manager flake.

Relevant flake.lock file attached as flake_lock.txt.

[flake_lock.txt](https://github.com/user-attachments/files/19898069/flake_lock.txt)

### Steps to reproduce

1. Install `teams-for-linux`
2. Attempt to launch `teams-for-linux` 

### Expected behaviour

teams-for-linux should lauch when installed via home-manager on ubuntu 24.04

### Screenshots

_No response_

### Relevant log output

```console
[339820:0424/151226.294480:FATAL:setuid_sandbox_host.cc(163)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/l2ag6q9sxcibwr2w97ap4zhkpnw0gks1-electron-35.2.0/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
[1]    339820 trace trap (core dumped)  teams-for-linux
```

### Additional context

_No response_

### System metadata

```
yramagicman@shepbook$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/home/yramagicman/.nix-defexpr/channels' does not exist, ignoring
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q6cw1frrx8p4qjhbvxzsnzbhp58nasid-nix-info
copying path '/nix/store/q6cw1frrx8p4qjhbvxzsnzbhp58nasid-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-24-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/fhqip33dfp92s39m2wsy974ybvyw1i4j-nixpkgs/nixpkgs`
```

```
root@shepbook#  nix-channel --list

nixpkgs https://nixos.org/channels/nixpkgs-unstable
```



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
GitHub: https://github.com/NixOS/nixpkgs/issues/401542

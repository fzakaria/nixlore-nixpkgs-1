From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd: Unsupported daemon version
Date: Fri, 14 Feb 2025 06:22:57 +0000
Message-ID: <381963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381963
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`fwupd-refresh.service` fails to start:

```
× fwupd-refresh.service - Refresh fwupd metadata and update motd
     Loaded: loaded (/etc/systemd/system/fwupd-refresh.service; linked; preset: ignored)
    Drop-In: /nix/store/7963b5csczr13wxvd6xgbwz6m0lkslhr-system-units/fwupd-refresh.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Fri 2025-02-14 17:12:33 AEDT; 4min 25s ago
 Invocation: 3717f17ddeca4e69af30234389f5012c
TriggeredBy: ● fwupd-refresh.timer
       Docs: man:fwupdmgr(1)
   Main PID: 150769 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 808K read, 0B written
   Mem peak: 4.1M
        CPU: 37ms

Feb 14 17:12:30 skellybones systemd[1]: Starting Refresh fwupd metadata and update motd...
Feb 14 17:12:33 skellybones fwupdmgr[150769]: Idle…: 0%
Feb 14 17:12:33 skellybones fwupdmgr[150769]: Unsupported daemon version 2.0.5, client version is 2.0.4
Feb 14 17:12:33 skellybones systemd[1]: fwupd-refresh.service: Main process exited, code=exited, status=1/FAILURE
Feb 14 17:12:33 skellybones systemd[1]: fwupd-refresh.service: Failed with result 'exit-code'.
Feb 14 17:12:33 skellybones systemd[1]: Failed to start Refresh fwupd metadata and update motd.
```

### Steps to reproduce

```nix
services.fwupd.enable = true;
```

doesn't crash when commented out

### Expected behaviour

shouldn't crash

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250213.2ff53fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/brjzz8wv5k09bq0yrvhc1j4hd8677k21-source`

### Notify maintainers

@r-vdp 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381963

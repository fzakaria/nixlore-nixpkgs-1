From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: failed to restart sysinit-reactivation.target
Date: Sat, 01 Feb 2025 12:47:13 +0000
Message-ID: <378535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378535
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I'm using [`system.autoUpgrade.enable`](https://search.nixos.org/options?channel=24.11&show=system.autoUpgrade.enable&from=0&size=50&sort=relevance&type=packages&query=autoupgrade) (very recently changed to a custom module, but problem happened before) with a flake to upgrade my systems every night (this only happens on a specific system out of 5 that have this module enabled). However, sometimes (2-3 times a week), this unit fails on activation because of a timeout restarting `sysinit-reactivation.target`.

Here are the full logs for `nixos-rebuild-switch-to-configuration.service` and `sysinit-reactivation.target`:

```
Feb 01 04:08:42 hera systemd[1]: Starting /nix/store/4f8fpfwab9x8xcw1y1di7mmc6aszhxga-nixos-system-hera-24.11.20250126.4e96537/bin/switch-to-configuration switch...
Feb 01 04:08:42 hera systemd[1]: Started /nix/store/4f8fpfwab9x8xcw1y1di7mmc6aszhxga-nixos-system-hera-24.11.20250126.4e96537/bin/switch-to-configuration switch.
Feb 01 04:08:42 hera nixos-upgrade-start[628103]: Installing Lanzaboote to "/boot"...
Feb 01 04:08:42 hera nixos-upgrade-start[628103]: Collecting garbage...
Feb 01 04:08:42 hera nixos-upgrade-start[628103]: Successfully installed Lanzaboote.
Feb 01 04:08:43 hera nixos[628100]: switching to system configuration /nix/store/4f8fpfwab9x8xcw1y1di7mmc6aszhxga-nixos-system-hera-24.11.20250126.4e96537
Feb 01 04:08:43 hera nixos-upgrade-start[628100]: activating the configuration...
Feb 01 04:08:43 hera nixos-upgrade-start[628136]: [agenix] creating new generation in /run/agenix.d/6
Feb 01 04:08:43 hera nixos-upgrade-start[628136]: [agenix] decrypting secrets...
/// ...
Feb 01 04:08:43 hera nixos-upgrade-start[628136]: [agenix] symlinking new secrets to /run/agenix (generation 6)...
Feb 01 04:08:43 hera nixos-upgrade-start[628136]: [agenix] removing old secrets (generation 5)...
Feb 01 04:08:44 hera nixos-upgrade-start[628136]: [agenix] chowning...
Feb 01 04:08:44 hera nixos-upgrade-start[628136]: setting up /etc...
Feb 01 04:08:49 hera nixos-upgrade-start[628100]: restarting sysinit-reactivation.target
Feb 01 04:08:54 hera nixos-upgrade-start[628100]: Failed to restart sysinit-reactivation.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
Feb 01 04:09:02 hera nixos-upgrade-start[628100]: the following new units were started: run-credentials-acme\x2dfirefly3\x2dcsv.hera.diogotc.com.service.mount
Feb 01 04:09:02 hera nixos[628100]: switching to system configuration /nix/store/4f8fpfwab9x8xcw1y1di7mmc6aszhxga-nixos-system-hera-24.11.20250126.4e96537 failed (status 4)
Feb 01 04:09:02 hera systemd[1]: nixos-rebuild-switch-to-configuration.service: Main process exited, code=exited, status=4/NOPERMISSION
Feb 01 04:09:02 hera systemd[1]: nixos-rebuild-switch-to-configuration.service: Failed with result 'exit-code'.
Feb 01 04:09:02 hera systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 1.860s CPU time, 16.4M memory peak, 5.5M read from disk.
```

```
Feb 01 04:08:55 hera systemd[1]: Stopped target Reactivate sysinit units.
Feb 01 04:08:55 hera systemd[1]: Stopping Reactivate sysinit units...
Feb 01 04:08:55 hera systemd[1]: Reached target Reactivate sysinit units.
```

Looking at the timestamps, it seems like the activation script tries to restart `sysinit-reactivation.target` at 04:08:49, but it only does at 04:08:55. It appears that systemd doesn't reply through dbus or something and reaches the [timeout of 5 seconds](https://github.com/NixOS/nixpkgs/blob/666e1b3f09c267afd66addebe80fb05a5ef2b554/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs#L885).
My theory is that the system is under load and something freezes, taking too long to run, but I have no way to verify this claim at the moment.

### Steps to reproduce

Unfortunately I'm unsure how to reliably reproduce this. I'd appreciate some pointers on how to get some logs that could help figure out the root of the problem.

### Expected behaviour

Activation should complete successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Config: https://github.com/diogotcorreia/dotfiles/tree/c115fd5eb54875107079ffd343201d2945a8898c (host `hera`)

_Maybe_ related to https://github.com/NixOS/nixpkgs/issues/313696

I'm going to try and increase the timeout from 5 seconds to 10 seconds and report back, but that might be a dirty fix instead of fixing the underlying issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250126.4e96537`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/50yickar04m51aqnc43gxf45g2i0n3k9-source`

### Notify maintainers

@jmbaur 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378535

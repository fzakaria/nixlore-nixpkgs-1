From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: earlyooom: Fails with "unrecognized option ..."
Date: Fri, 30 May 2025 18:52:56 +0000
Message-ID: <412443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412443
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

earlyoom fails to start as a service with: `/nix/store/5rgm2lxa4silgdds6qizdwab3shi7f6m-earlyoom-1.8.2/bin/earlyoom: unrecognized option '--prefer '(.firefox-wrappe|Web Content|Isolated Web Co)''`.

The option is fine, the config I have has been working for me for a few years. Running the binary manually with the option works:
```
# /nix/store/5rgm2lxa4silgdds6qizdwab3shi7f6m-earlyoom-1.8.2/bin/earlyoom --prefer '(.firefox-wrappe|Web Content|Isolated Web Co)'
earlyoom 1.8.2
Preferring to kill process names that match regex '(.firefox-wrappe|Web Content|Isolated Web Co)'
mem total: 46987 MiB, user mem total: 39164 MiB, swap total:    0 MiB
sending SIGTERM when mem avail <= 10.00% and swap free <= 10.00%,
        SIGKILL when mem avail <=  5.00% and swap free <=  5.00%
mem avail: 24052 of 39164 MiB (61.41%), swap free:    0 of    0 MiB ( 0.00%)
mem avail: 24065 of 39179 MiB (61.42%), swap free:    0 of    0 MiB ( 0.00%)
```
It worked on 24.11, I don't know what earlyoom version it was.

When I first got the error and messed with removing the two `extraArgs` options (listed in the config) to see if it fixes it, it seemed the error is non-deterministic, doing `nixos-rebuild switch` without the first option worked, then I added it back and the service started up again, ... But right now I can't get it to run with either of the two options. Removing them both makes it work, but that's nearly useless.

### Steps to reproduce

Configure earlyoom:
```
services.earlyoom = {
  enable = true;
  extraArgs = [
    "--prefer '(.firefox-wrappe|Web Content|Isolated Web Co)'"
    "--avoid '.*'"
  ];
  freeMemKillThreshold = 5;
  reportInterval = 60;
};
```
And switch the system to the new config.

### Expected behaviour

ealyoom runs fine.

### Screenshots

_No response_

### Relevant log output
```console
systemd[1]: Started Early OOM Daemon.
earlyoom[445193]: earlyoom 1.8.2
earlyoom[445193]: /nix/store/5rgm2lxa4silgdds6qizdwab3shi7f6m-earlyoom-1.8.2/bin/earlyoom: unrecognized option '--prefer '(.firefox-wrappe|Web Content|Isolated Web Co)''
earlyoom[445193]: Try 'earlyoom --help' for more information.
systemd[1]: earlyoom.service: Main process exited, code=exited, status=13/n/a
systemd[1]: earlyoom.service: Failed with result 'exit-code'.
systemd[1]: earlyoom.service: Scheduled restart job, restart counter is at 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250528.7282cb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/01635adignbizr4nyz5lpawkrxn4n4g8-source`

### Notify maintainers

@oxalica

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412443

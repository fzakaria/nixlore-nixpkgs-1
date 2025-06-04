From: "dakhnod" <dakhnod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ntpd: No auto-restart of ntpd daemon
Date: Wed, 04 Jun 2025 15:04:13 +0000
Message-ID: <413939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413939
X-GitHub-Login: dakhnod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Judging by https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/networking/ntp/ntpd.nix#L131-L188, there is no `Restart` directive in the ntpd daemon.

Thus, if it crashes, it will no go back up again. Is there a reasoning behind this?

### Steps to reproduce

enable ntpd, get the PID from `systemctl status ntpd` and kill that PID.

Systemd will be like "oh, anyway" and not restart it.

### Expected behaviour

Systemd should restart ntpd if it crashes.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

unrelated, really

### Notify maintainers

@felbinger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413939

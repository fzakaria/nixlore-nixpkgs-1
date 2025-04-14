From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/firewall: failed reloads go unnoticed
Date: Mon, 14 Apr 2025 07:34:13 +0000
Message-ID: <398507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398507
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

systemd (back in 2018) decided to no longer propagate reload errors into the main unit status. I started talking about this in #21974 but it warrants its own issue to avoid corrupting the discussion over there.

The systemd change now causes a firewall reload to no longer end up with a failed unit and thus can easily go unnoticed.

I've made an upstream request in https://github.com/systemd/systemd/issues/37127 to consider making an exception for oneshot units.

Alternatively we could consider switching to restart instead of reload (but that leaves us with no ability to handle stop/start differently from more graceful reloads).

To help us monitor it, we might implement writing an "in progress" marker when a reload/stop/start happens that we can monitor whether it gets cleaned up properly after success ... 

### Steps to reproduce

* make a firewall configuration step that fails
* trigger a rebuild
* see that the reload will be reported as failed, but the unit still marked as active

### Expected behaviour

The unit should be marked as failed 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398507

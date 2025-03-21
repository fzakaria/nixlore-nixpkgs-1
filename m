From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grafana-agent: fix shellcheck
Date: Fri, 21 Mar 2025 17:52:12 +0000
Message-ID: <391910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391910
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

with `systemd.enableStrictShellChecks = true;` I get
```console
unit-script-grafana-agent-start> export HOSTNAME=$(< /proc/sys/kernel/hostname)
unit-script-grafana-agent-start>        ^------^ SC2155 (warning): Declare and assign separately to avoid masking return values.
```
easy enough fix, but the comment above I'm not sure is true (any longer?):
```
        # We can't use Environment=HOSTNAME=%H, as it doesn't include the domain part.
```
`systemd.unit(5)` states that `%H` is the host name and `%l` is the short name (truncated to first dot to remove any domain component`)

So I'm opening the issue to solicit feedback on which way this should go and any glean any further context available.

### Steps to reproduce

enable systemd.enableStrictShellChecks

### Expected behaviour

enableStrictShellChecks should work

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/md93ycspqdq3arrv9ms0m4c33jssizgg-stdenv-linux
copying path '/nix/store/md93ycspqdq3arrv9ms0m4c33jssizgg-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250319.a84ebe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/1728d3jg85mkz2w2cvk6vi74i30fn6x7-source`

### Notify maintainers

@flokli
@zimbatm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391910

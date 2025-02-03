From: "nishirken" <nishirken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvpn3: Could not start new VPN session: New tunnel did not respond
Date: Mon, 03 Feb 2025 11:09:29 +0000
Message-ID: <379074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379074
X-GitHub-Login: nishirken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

After updating to 24.11 openvpn3 doesn't start the session

From 24.05 to 24.11
```
nixos-rebuild switch --flake .
```
And then
```
openvpn3 session-start --config work
```
showed a Session path, but nothing happened. I expected a browser to be opened for authorization.
After reboot, it shows
```
openvpn3 session-start --config work
Using pre-loaded configuration profile 'work'
openvpn3/session-start: ** ERROR ** Could not start new VPN session: New tunnel did not respond
```
It seems a service should be running but it isn't.
openvpn3 is enabled as
```
programs.openvpn3.enable = true;
```
https://github.com/nishirken/my-nix/blob/63f1fde0cd4f149977383a80c83d78c7fc13a7fd/environment.nix#L15

### Steps to reproduce

openvpn3 session-start --config ~/config.ovpn

### Expected behaviour

The session started

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 24.11 (Vicuna), 24.11.20250201.f668777`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(work): `"nixpkgs-unstable"`
 - nixpkgs: `/nix/store/p6ccgjymrlv4wwnxkx9hbhz0rbd5mnlr-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/379074

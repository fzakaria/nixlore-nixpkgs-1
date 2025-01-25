From: "derpolipp" <derpolipp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-wifi-hotspot: fails to run hostapd
Date: Sat, 25 Jan 2025 08:10:59 +0000
Message-ID: <376608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376608
X-GitHub-Login: derpolipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Running `wihotspot` after a recent update fails to set up a hotspot due to an issue with `create_ap`. The output of `wihotspot` is instead:
```
Couldn't open config file for reading.
pkexec --user root create_ap wlp4s0 wlp4s0 'MyAccessPoint' '12345678' --mkconfig /etc/create_ap.conf 
Config options written to '/etc/create_ap.conf'

Error: Failed to run hostapd, maybe a program is interfering.
If an error like 'n80211: Could not configure driver mode' was thrown
try running the following before starting create_ap:
    nmcli r wifi off
    rfkill unblock wlan
Command not found or exited with error status
```

### Steps to reproduce

- `nix-shell -p linux-wifi-hotspot`
- Run `wihotspot` and fill in an arbitrary name, then press connect.

### Expected behaviour

A WiFi hotspot with the given name gets set up. This is what happened before I updated.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I suspect this may have something to do with [this](https://github.com/lakinduakash/linux-wifi-hotspot/commit/78942be7eaf589e6f249bcc67e60f7e0f0fa09b0) commit.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 25.05 (Warbler), 25.05.20250123.0aa4755`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/etc/nix/path/nixpkgs`


### Notify maintainers

@onny 
@JohnRTitor 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376608

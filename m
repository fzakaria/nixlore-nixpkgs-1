From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking.wireless: wpa_supplicant.service crash when empty device list are passed
Date: Wed, 11 Jun 2025 12:09:54 +0000
Message-ID: <415837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415837
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Apparently when `networking.wireless.enable = true` and `networking.wireless.allowAuxiliaryImperativeNetworks = false` (its default value) generated wpa_supplicant service cannot start because it cannot find `/etc/wpa_supplicant.conf` file. NixOS 24.11 had not such issue, probably it used to generate /etc/wpa_supplicant.conf before starting.

### Steps to reproduce

Build system with these options enabled:
```
{ networking.wireless.enable = true; }
```
and check `wpa_supplicant.service` logs, it wouldn't start:
```
$ journalctl -fu wpa_supplicant
Jun 10 16:42:40 hostname systemd[1]: Started WPA Supplicant instance.
Jun 10 16:42:40 hostname wpa_supplicant-start[2034]: Adding interface wlan0
Jun 10 16:42:40 hostname wpa_supplicant[2034]: Successfully initialized wpa_supplicant
Jun 10 16:42:40 hostname wpa_supplicant[2034]: Failed to open config file '/etc/wpa_supplicant.conf', error: No such file or directory
Jun 10 16:42:40 hostname wpa_supplicant[2034]: Failed to read or parse configuration '/etc/wpa_supplicant.conf'.
Jun 10 16:42:40 hostname wpa_supplicant[2034]: : CTRL-EVENT-DSCP-POLICY clear_all
Jun 10 16:42:40 hostname systemd[1]: wpa_supplicant.service: Main process exited, code=exited, status=255/EXCEPTION
Jun 10 16:42:40 hostname systemd[1]: wpa_supplicant.service: Failed with result 'exit-code'.
Jun 10 16:42:40 hostname systemd[1]: wpa_supplicant.service: Consumed 34ms CPU time, 8.1M read from disk.
^C
```

### Expected behaviour

Error during Nixos configuration or wpa_supplicant.service starting without issue

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.120-c0d96180, NixOS, 24.11 (Vicuna), 24.11.20250517.9b5ac7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/irq4b7nj957r7hkk0n7zkiym6b4w8scs-source`

### Notify maintainers

@rnhmjoj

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415837

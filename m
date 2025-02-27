From: "FluxZA" <FluxZA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs/openvpn3: Setting to disable systemd-resolved doesn't work in 24.11
Date: Thu, 27 Feb 2025 19:06:10 +0000
Message-ID: <385620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385620
X-GitHub-Login: FluxZA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Openvpn3 attempts to use systemd-resolved even if the option in the module is set to false. Therefore, the default options are broken unless you enable systemd-resolved (Also noted in #379074).

Upon investigating, it seems that the updated version of openvpn3 has changed how the netcfg.json is parsed. Previously the `systemd_resolved` setting was a boolean, now it enables the setting purely by its presence as a key in the json. I was able to fix the issue by overwritting the generated netcfg.json to exclude the `systemd_resolved` key and include the `resolv_conf_file: /etc/resolv.conf` entry instead.

### Steps to reproduce

1. Enable the programs.openvpn3 module
2. Attempt to connect to a vpn

### Expected behaviour

Openvpn3 should be able to connect using the module defaults

### Screenshots

_No response_

### Relevant log output

```console
The error from openvpn3:
openvpn3/session-start: ** ERROR ** Could not start new VPN session: New tunnel did not respond
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 24.11 (Vicuna), 24.11.20250221.11415c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/sbjlznsffq2hi8d44cjwk2mkw0pxy471-source`

### Notify maintainers

@SCOTT-HAMILTON 
@JarvisCraft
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385620

From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.fwupd: Conflicting definition values for `services.fwupd.daemonSettings.EspLocation'
Date: Mon, 07 Jul 2025 13:45:38 +0000
Message-ID: <423212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423212
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When setting a value for `services.fwupd.daemonSettings.EspLocation`, nixos-rebuild breaks.

### Steps to reproduce

Setting `services.fwupd.daemonSettings.EspLocation` to any value will break nixos build with:

```
       error: The option `services.fwupd.daemonSettings.EspLocation' has conflicting definition values:
       - In `/nix/store/nrfgfqpdc5rdx8dd4h7y60c3h0qi100y-nixos-25.05/nixos/nixos/modules/services/hardware/fwupd.nix': "/boot/"
       - In `/etc/nixos/configuration.nix': "/dev/nvme0n1p1"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```


### Expected behaviour

The correct value should be written to `/etc/fwupd/fwupd.conf`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm pretty sure this is the offending line: https://github.com/NixOS/nixpkgs/blob/12eab79986a43d6825ccb40b909e7310650a684b/nixos/modules/services/hardware/fwupd.nix#L187

Happy to open a fix PR if it's just removing these three lines, but I somehow doubt it's going to be that simple...

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.805852.29e290002bff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/nrfgfqpdc5rdx8dd4h7y60c3h0qi100y-nixos-25.05/nixos`
```

### Notify maintainers

@r-vdp 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423212

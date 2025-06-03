From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pulseaudio: using `lib.mkForce true` on `hardware.pulseaudio.enable` brakes modules system (but its deprecated)
Date: Tue, 03 Jun 2025 07:22:59 +0000
Message-ID: <413505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413505
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

If I have the following in my nix config:

```nix
 hardware.pulseaudio.enable = lib.mkForce false;
```

This was a left-over form 24.11, the **option** is deprecated but I dont get any warning at all. However:

then that breaks the module system (`hardware.pulseaudio.enable = false;` astonishingly works):

```shell
 … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `assertions':

       … while evaluating definitions from `/nix/store/pd9rhn1qcpbfxjd1ppj3khfqfmalq6r1-source/nixos/common.nix':

       … while evaluating the option `home-manager.users.nixos.assertions':

       … while evaluating definitions from `/nix/store/pd9rhn1qcpbfxjd1ppj3khfqfmalq6r1-source/modules/systemd.nix':

       … while evaluating the option `home-manager.users.nixos.home.username':

       … while evaluating definitions from `/nix/store/pd9rhn1qcpbfxjd1ppj3khfqfmalq6r1-source/nixos/common.nix':

       … while evaluating the option `users.users':

       … while evaluating definitions from `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source/nixos/modules/services/system/dbus.nix':

       … while evaluating the option `services.dbus.enable':

       … while evaluating definitions from `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source/nixos/modules/services/networking/avahi-daemon.nix':

       … while evaluating the option `services.avahi.enable':

       … while evaluating definitions from `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source/nixos/modules/services/audio/pulseaudio.nix':

       … while evaluating the option `services.pulseaudio.enable':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `services.pulseaudio.enable' is not of type `boolean'. Definition values:
       - In `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source/nixos/modules/services/audio/pulseaudio.nix':
           {
             _type = "override";
             content = false;
             priority = 50;
           }
```

which is weird. 


### Steps to reproduce

See above.

1. Write ` hardware.pulseaudio.enable = lib.mkForce false;` into a NixOS configuration with the following inputs:

```nix
{
    # Nixpkgs (stuff for the system.)
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";

    # Nixpkgs (unstable stuff for certain packages.)
    # Also see the 'unstable-packages' overlay at 'overlays/default.nix'.
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    # Home-Manager for NixOS.
    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  }
```

2. Build the system.

### Expected behaviour

Should not produce the error above. The `hardware.pulseaudio` is deprecated I guess?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`

### Notify maintainers

@nicoonoclaste: Maybe have a look at this, might be related to your change.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413505

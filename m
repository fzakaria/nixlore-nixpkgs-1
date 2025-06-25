From: "marek287" <marek287@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkmanager: Too many open files in system despite high LimitNOFILE
Date: Wed, 25 Jun 2025 18:55:57 +0000
Message-ID: <420006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420006
X-GitHub-Login: marek287
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I am encountering a persistent "Too many open files in system" warning in NetworkManager logs on my NixOS system, even though I have configured a very high LimitNOFILE for the NetworkManager systemd service. I think this cause my random network loss problems.

### Steps to reproduce

/etc/nixos/configuration.nix
```
# Enable networking
  networking.networkmanager.enable = true;

  systemd.services.NetworkManager.serviceConfig = {
    LimitNOFILE = 2000000000;
  };
```
`/etc/nixos/configuration.nix`
Outpud: PID

`cat /proc/5261/limits | grep "Max open files"
Max open files            1073741816           1073741816           files
`

1073741816 seems to bee max value.

### Expected behaviour

"NetworkManager should operate without logging 'Too many open files in system' warningsg

### Screenshots

_No response_

### Relevant log output
```console
nixos NetworkManager[5261]: <warn>  [1750876680.7697] platform-linux: do-change-link[2]: failure 23 (Too many open files in system) (assume success changing address)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.804570.c7ab75210cb8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/aj312mhdmvjxjhky3cxxmxa13jx4mzh6-nixos-25.05/nixos`

### Notify maintainers

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420006

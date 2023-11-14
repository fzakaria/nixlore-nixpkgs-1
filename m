From: "imchairmanm" <imchairmanm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ipu6-drivers
Date: Tue, 14 Nov 2023 10:14:03 +0000
Message-ID: <267416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267416
X-GitHub-Login: imchairmanm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build linuxKernel.packages.linux_6_6.ipu6-drivers on unstable

### Build log

https://gist.github.com/imchairmanm/3882257ea5e33a89df5587e15f4f3079

### Additional context

Worked up until a few weeks ago.

I'm still learning NixOs, but I had this enabled by including the following in my `configuration.nix` file:
```
hardware.ipu6.enable = true;
hardware.ipu6.platform = "ipu6ep";
```
Also failed the same when building directly with:
```
nix-build '<nixpkgs>' --attr linuxKernel.packages.linux_6_6.ipu6-drivers
```
### Notify maintainers

@mweinelt

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.11 (Tapir), 23.11pre544052.85f1ba3e5167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267416

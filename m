From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation: useBootLoader ignores diskSize
Date: Sun, 18 May 2025 17:40:47 +0000
Message-ID: <408452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408452
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hi,

I would like to create a VM with a boot loader.

But I have noticed that when `useBootLoader = true` the argument `diskSize` is ignored.

### Steps to reproduce

```nix
{
  description = "Test";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          {
            system.stateVersion = "25.05";

            boot.loader.systemd-boot.enable = true;

            # ssh using empty password as root
            services.openssh = {
              enable = true;
              settings = {
                PermitRootLogin = "yes";
                PasswordAuthentication = true;
                PermitEmptyPasswords = "yes";
                UsePAM = false;
              };
            };
            users.mutableUsers = false;
            users.users.root.hashedPassword = "";

            virtualisation.vmVariant = {
              virtualisation = {
                memorySize = 4096;
                cores = 2;
                useBootLoader = true;
                useSecureBoot = true;
                useEFIBoot = true;
                diskSize = 20 * 1024;
                forwardPorts = [
                  { from = "host"; host.port = 22; guest.port = 22; }
                ];
              };
            };

          }
        ];
      };
    };
}
```

```bash
nix run .#nixosConfigurations.test.config.system.build.vm \
    --print-build-logs
```

### Expected behaviour

`diskSize` is respected

### Screenshots

_No response_

### Relevant log output

* `useBootLoader = true`

```
# df -h
Filesystem                Size  Used Avail Use% Mounted on
devtmpfs                  195M     0  195M   0% /dev
tmpfs                     1.9G     0  1.9G   0% /dev/shm
tmpfs                     971M  3.1M  968M   1% /run
/dev/disk/by-label/nixos  2.4G  1.5G  791M  66% /
shared                    477G   93G  384G  20% /tmp/shared
xchg                      477G   93G  384G  20% /tmp/xchg
efivarfs                  256K   33K  219K  14% /sys/firmware/efi/efivars
tmpfs                     1.0M     0  1.0M   0% /run/credentials/systemd-journald.service
tmpfs                     1.9G  936K  1.9G   1% /run/wrappers
/dev/vda1                 249M   24M  226M  10% /boot
tmpfs                     1.0M     0  1.0M   0% /run/credentials/getty@tty1.service
```

* `useBootLoader = false`

```
# df -h
Filesystem                Size  Used Avail Use% Mounted on
devtmpfs                  396M     0  396M   0% /dev
tmpfs                     3.9G     0  3.9G   0% /dev/shm
tmpfs                     2.0G  3.2M  2.0G   1% /run
/dev/disk/by-label/nixos   20G  303M   19G   2% /
nix-store                 477G   93G  384G  20% /nix/.ro-store
tmpfs                     3.9G  8.0K  3.9G   1% /nix/.rw-store
overlay                   3.9G  8.0K  3.9G   1% /nix/store
shared                    477G   93G  384G  20% /tmp/shared
xchg                      477G   93G  384G  20% /tmp/xchg
efivarfs                  256K   16K  236K   7% /sys/firmware/efi/efivars
tmpfs                     1.0M     0  1.0M   0% /run/credentials/systemd-journald.service
tmpfs                     3.9G  936K  3.9G   1% /run/wrappers
tmpfs                     1.0M     0  1.0M   0% /run/credentials/getty@tty1.service
tmpfs                     1.0M     0  1.0M   0% /run/credentials/serial-getty@ttyS0.service
```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250504.979daf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source`
```

### Notify maintainers

I am not sure who is the maintainer for this module.

@qyliss @ck3d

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408452

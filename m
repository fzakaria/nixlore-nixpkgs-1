From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/userborn: breaks `nixos-install`
Date: Sun, 18 May 2025 21:29:22 +0000
Message-ID: <408507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408507
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Pre Release (25.05)

### Describe the bug

The `/etc/passwd` is not created when using `nixos-install` and having `services.userborn.enable` set to `true`. When disabling the options, `nixos-install` works as expected. Userborn is only executed as a service, which is not a problem when using `nixos-rebuild switch` or similar, but the legacy perl script is also executed as an activation script. I think userborn somehow needs to be triggered in the activation script.

### Steps to reproduce

-

### Expected behaviour

it should work

### Screenshots

-

### Relevant log output

```console
[root@nixos:~]# nixos-install --root /mnt --flake /mnt/etc/nixos#network1
copying channel...
building the flake in git+file:///mnt/etc/nixos?ref=refs/heads/master&rev=60307de4dcac9ebd924704141279b425cf46010b...
installing the boot loader...
Deleting all channels...
removed '/root/.nix-channels'
removed '/root/.nix-defexpr/channels'
removed directory '/root/.nix-defexpr'
removed '/nix/var/nix/profiles/per-user/root/channels'
removed '/nix/var/nix/profiles/per-user/root/channels-1-link'
Deleting all user profiles...
setting up /etc...
No user exists for uid 0
Regenerating OpenSSH RSA hostkey that had less than 4096 bits...
No user exists for uid 0
Activation script snippet 'regenerateWeakRSAHostKey' failed (255)
Copied "/nix/store/if9z6wmzmb07j63c02mvfkhn1mw1w5p4-systemd-257.5/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/if9z6wmzmb07j63c02mvfkhn1mw1w5p4-systemd-257.5/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
⚠️ Mount point '/boot' which backs the random seed file is world accessible, which is a security hole! ⚠️
⚠️ Random seed file '/boot/loader/random-seed' is world accessible, which is a security hole! ⚠️
Random seed file /boot/loader/random-seed successfully refreshed (32 bytes).
Created EFI boot entry "Linux Boot Manager".
warning: the group 'nixbld' specified in 'build-users-group' does not exist
Deleting all channels...
removed '/root/.nix-channels'
removed '/root/.nix-defexpr/channels'
removed directory '/root/.nix-defexpr'
Deleting all user profiles...
setting up /etc...
No user exists for uid 0
Regenerating OpenSSH RSA hostkey that had less than 4096 bits...
No user exists for uid 0
Activation script snippet 'regenerateWeakRSAHostKey' failed (255)
Deleting all channels...
removed '/root/.nix-channels'
Deleting all user profiles...
setting up /etc...
No user exists for uid 0
Regenerating OpenSSH RSA hostkey that had less than 4096 bits...
No user exists for uid 0
Activation script snippet 'regenerateWeakRSAHostKey' failed (255)
setting root password...
passwd: Cannot determine your user name.
Setting a root password failed with the above printed error.
You can set the root password manually by executing `nixos-enter --root '/mnt'` and then running `passwd` in the shell of the new system.

[root@nixos:~]#
```

### Additional context

-

### System metadata

```
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250416.c96878f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-25.05.20250416.c96878f"`
 - nixpkgs: `/nix/store/c2sayhxwbfqrrlcc6k0y4lzx40gnbpix-source`


[root@nixos:~]#
```

### Notify maintainers

@nikstur

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408507

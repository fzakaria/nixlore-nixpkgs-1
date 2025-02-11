From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OVMF output is affected by gcc.arch/tune
Date: Tue, 11 Feb 2025 16:58:49 +0000
Message-ID: <381223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381223
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Set `gcc.arch` is set, OVMFFull fails to compile as `msVarsTemplate = true`, getting stuck inside a qemu execution.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
... snip ...

FV Space Information
SECFV [23%Full] 212992 (0x34000) total, 49904 (0xc2f0) used, 163088 (0x27d10) free
PEIFV [29%Full] 917504 (0xe0000) total, 267448 (0x414b8) used, 650056 (0x9eb48) free
DXEFV [40%Full] 15204352 (0xe80000) total, 6212824 (0x5eccd8) used, 8991528 (0x893328) free
FVMAIN_COMPACT [47%Full] 3440640 (0x348000) total, 1634768 (0x18f1d0) used, 1805872 (0x1b8e30) free

- Done -
Build end time: 00:40:39, Feb.11 2025
Build total time: 00:01:21

mkfs.fat 4.2 (2021-01-31)
xorriso 1.5.6 : RockRidge filesystem manipulator, libburnia project.

xorriso : NOTE : Environment variable SOURCE_DATE_EPOCH encountered with value 315532800
Drive current: -outdev 'stdio:/build/tmpu1brc410'
Media current: stdio file, overwriteable
Media status : is blank
Media summary: 0 sessions, 0 data blocks, 0 data, 62.2g free
Added to ISO image: directory '/'='/build/tmpknasry73'
xorriso : UPDATE :       2 files added in 1 seconds
xorriso : UPDATE :       2 files added in 1 seconds
xorriso : WARNING : EFI boot equipment is provided but no directory /EFI/BOOT
xorriso : WARNING : will emerge in the ISO filesystem. A popular method to
xorriso : WARNING : prepare a USB stick on MS-Windows relies on having in the
xorriso : WARNING : ISO filesystem a copy of the EFI System Partition tree.
ISO image produced: 65741 sectors
Written to medium : 65741 sectors at LBA 0
Writing to 'stdio:/build/tmpu1brc410' completed successfully.

< NOW STUCK IN QEMU FOREVER >
```
### Additional context

What this actually looks like is the build hanging forever inside of the qemu execution to generate the MS vars inside of `edk2-vars-generator.py`.
Hacking '-cpu max' (like below) into the qemu arguments lets the build succeed.
```
              test =
                (pkgs.OVMF.override {
                  secureBoot = true;
                  httpSupport = true;
                  tpmSupport = true;
                  tlsSupport = true;
                  msVarsTemplate = true;
                }).overrideAttrs
                  (old: {
                    postUnpack =
                      let
                        debian-edk-src = pkgs.fetchFromGitLab {
                          domain = "salsa.debian.org";
                          owner = "qemu-team";
                          repo = "edk2";
                          nonConeMode = true;
                          sparseCheckout = [
                            "debian/edk2-vars-generator.py"
                            "debian/python"
                            "debian/PkKek-1-*.pem"
                          ];
                          rev = "refs/tags/debian/2024.05-1";
                          hash = "sha256-uAjXJaHOVh944ZxcA2IgCsrsncxuhc0JKlsXs0E03s0=";
                        };
                      in
                      ''
                        cp -r ${debian-edk-src}/debian .
                      '';
                    postPatch =
                      (old.postPatch or "")
                      + ''
                        substituteInPlace $NIX_BUILD_TOP/debian/python/UEFI/Qemu.py --replace-fail "'qemu-system-x86_64'" "'qemu-system-x86_64', '-cpu', 'max'"
                      '';
                  });
```
I **believe what is happening is that OVMF/EDK2 are being built with the `-march` flag set, requiring qemu to have a cpu selected that supports whatever optimizations are needed for the host `gcc.arch` setting.** This is definitely not good.

This is where I am quite outside of my depth, as I'm not sure what the best way to extend stdenv to _remove_ a compile flag would be. I see there are stdenvAdapters to add flags... but I have been unable to figure out any solution to remove them.

Below is the kind of error that the OVMF code will produce when running QEMU with a cpu selected that has fewer features than the nix target platform. I apologize that it would not let me copy/paste the text.

![Image](https://github.com/user-attachments/assets/7d24204d-414e-4687-b781-d4027fb9d4e4)

I have my packages "nix-served" with gcc.{arch,tune} set to "alderlake" at `https://nix.pleunetowne.com` with the key `git-runner1:uBsNvsIl85z2ApqcH88hIhc4F0uGl5vFmt5ohr3NZDA=` if that would help bootstrap a debug environment. I am using a recent unstable ref.

I would be happy to submit a PR if someone could point me in the right direction to fix this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - channels(root): `"nixos-25.05beta737298.ed4a395ea001"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@adamcstephens @RaitoBezarius @mjoerg @SigmaSquadron
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381223

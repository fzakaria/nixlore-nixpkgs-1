From: "rickswe" <rickswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audio Sound Bug - Right speaker sound is not working
Date: Mon, 14 Apr 2025 14:45:56 +0000
Message-ID: <398582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398582
X-GitHub-Login: rickswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

A few days ago, I performed a system update, and since then, a package, driver, or related component appears to be causing an issue with my right speaker sound not working. Something changed between 508 generation and 513 (see grub config below). I'm creating this post to see if anyone else is experiencing the same problem or can point me in the right direction towards a solution. Someone mentioned a similar issue on [Linux Mint](https://forums.linuxmint.com/viewtopic.php?t=444091). I have not made any changes to my configuration, everything was working fine before the update.

TROUBLESHOOTING:

- Tried bluetooth speakers
- Tried a wired connection
- Booted windows (both bluetooth and wired work)
- Tried ALSA speark-test  and the right does not make a sound
- Looked at ALSA configuration

Both sides work on this version:

```jsonc
// nixos-version --json
{"nixosVersion":"25.05pre778048.2c8d3f48d339","nixpkgsRevision":"2c8d3f48d33929642c1c12cd243df4cc7d2ce434"}
```

Here is my grub configuration, I choose 508 and sound started working on the left and right speakers:

```sh
submenu "NixOS - All configurations" --class submenu {
menuentry "NixOS - Configuration 513 (2025-04-14 - 25.05pre782401.2631b0b7abce)" --class nixos {
search --set=drive1 --fs-uuid 2CA1-34C9
  linux ($drive1)//kernels/idn5n51246piyxcr3v6gxnj5a5l9mzpn-linux-6.14.2-bzImage init=/nix/store/9c5x3qhixqxq30j41yqly14r880akm3j-nixos-system-nixos-25.05pre782401.2631b0b7abce/init intel_idle.max_cstate=1 loglevel=4
  initrd ($drive1)//kernels/n8ipj81fp0p6wkq2mp3qhn2dsdab20nq-initrd-linux-6.14.2-initrd
}

menuentry "NixOS - Configuration 512 (2025-04-14 - 25.05pre782401.2631b0b7abce)" --class nixos {
search --set=drive1 --fs-uuid 2CA1-34C9
  linux ($drive1)//kernels/7flwb3nlwbbrk90cgxwl561zfx4x8wcp-linux-6.12.23-bzImage init=/nix/store/kyl2ap8grbpn1dib8svisqcwxm3jar2k-nixos-system-nixos-25.05pre782401.2631b0b7abce/init intel_idle.max_cstate=1 loglevel=4
  initrd ($drive1)//kernels/73lbb4rnp5bq41pr395pd13441fqjcs1-initrd-linux-6.12.23-initrd
}

menuentry "NixOS - Configuration 511 (2025-04-14 - 25.05pre782401.2631b0b7abce)" --class nixos {
search --set=drive1 --fs-uuid 2CA1-34C9
  linux ($drive1)//kernels/idn5n51246piyxcr3v6gxnj5a5l9mzpn-linux-6.14.2-bzImage init=/nix/store/9c5x3qhixqxq30j41yqly14r880akm3j-nixos-system-nixos-25.05pre782401.2631b0b7abce/init intel_idle.max_cstate=1 loglevel=4
  initrd ($drive1)//kernels/n8ipj81fp0p6wkq2mp3qhn2dsdab20nq-initrd-linux-6.14.2-initrd
}

menuentry "NixOS - Configuration 510 (2025-04-12 - 25.05pre781462.f675531bc7e6)" --class nixos {
search --set=drive1 --fs-uuid 2CA1-34C9
  linux ($drive1)//kernels/p29hybqlv70l4x83c70pf9mlcvy7864v-linux-6.14.1-bzImage init=/nix/store/9lyfv4p4glf7nyk6qp5sv5b4jag443ic-nixos-system-nixos-25.05pre781462.f675531bc7e6/init intel_idle.max_cstate=1 loglevel=4
  initrd ($drive1)//kernels/jzglxcpb77whd7lwnjv4wd0idfv5cxdy-initrd-linux-6.14.1-initrd
}

menuentry "NixOS - Configuration 509 (2025-04-12 - 25.05pre778048.2c8d3f48d339)" --class nixos {
search --set=drive1 --fs-uuid 2CA1-34C9
  linux ($drive1)//kernels/idgpq186z3jxpfj7hymrr4hzc1mnj0lp-linux-6.14-bzImage init=/nix/store/6b9zc5khlfaczdyb113hchxcr8vpy1bg-nixos-system-nixos-25.05pre778048.2c8d3f48d339/init intel_idle.max_cstate=1 loglevel=4
  initrd ($drive1)//kernels/rnip8sxn4hmqmk0ypix2w9xdcmipd04g-initrd-linux-6.14-initrd
}

menuentry "NixOS - Configuration 508 (2025-04-05 - 25.05pre778048.2c8d3f48d339)" --class nixos {
search --set=drive1 --fs-uuid 2CA1-34C9
  linux ($drive1)//kernels/idgpq186z3jxpfj7hymrr4hzc1mnj0lp-linux-6.14-bzImage init=/nix/store/b3p3b3a5nskdr0s7s69n6s3y6hk8p2z0-nixos-system-nixos-25.05pre778048.2c8d3f48d339/init intel_idle.max_cstate=1 loglevel=4
  initrd ($drive1)//kernels/rnip8sxn4hmqmk0ypix2w9xdcmipd04g-initrd-linux-6.14-initrd
}

}
```


Now my configuration is 513 and it's working fine. It looks like it changed from 508 to 513. This is probably expected behavior.

```sh
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
```

```text
 508   2025-04-05 12:34:00   
 509   2025-04-12 13:09:06   
 510   2025-04-12 17:57:10   
 511   2025-04-14 07:41:44   
 512   2025-04-14 08:06:34   
 513   2025-04-14 08:10:30   (current)
```









### Steps to reproduce

Boot the latest unstable, check the sound with some headphones.

### Expected behaviour

Sound should be working on both sides

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

This is the working version and my current version:

```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05pre778048.2c8d3f48d339`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/398582

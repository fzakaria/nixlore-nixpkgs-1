From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox-GuestAdditions: VMSVGA no longer working as expected in unstable
Date: Mon, 17 Mar 2025 19:24:33 +0000
Message-ID: <390737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390737
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Up until around last week, I had been using two VirtualBox NixOS guests on a Windows host under the latest VirtualBox 7.1.6 using the VMSVGA display option in the guest settings.  However, that is now breaking when X is trying to load giving the following error:

```
[    18.418] (II) vmware(0): Initialized VMWARE_CTRL extension version 0.2
[    18.418] (II) vmware(0): vgaHWGetIOBase: hwp->IOBase is 0x03d0
[    18.418] (EE) vmware(0): Unable to map mmio BAR. Invalid argument (22)
[    19.085] (EE) vmware(0): Unable to map frame buffer BAR. Invalid argument (22)
[    19.086] (EE)
[    19.086] (EE) Backtrace:
[    19.086] (EE) 0: /nix/store/8lfqzlmg0cddfz9j22050mcmw34is7jc-xorg-server-21.1.16/bin/X (OsSigHandler+0x33) [0x5cc453]
[    19.086] (EE) unw_get_proc_name failed: no unwind info found [-10]
[    19.086] (EE) 1: /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/libc.so.6 (?+0x0) [0x7f7ae43a4f30]
[    19.086] (EE) 2: /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/libc.so.6 (__memset_avx2_unaligned_erms+0x49) [0x7f7ae44d9b89]
[    19.086] (EE) 3: /nix/store/1l8f8g1q4nczssafpsmzh0mjv75y4ic5-xf86-video-vmware-13.4.0/lib/xorg/modules/drivers/vmware_drv.so (VMWAREScreenInit+0x15c) [0x7f7ae3d7169c]
[    19.086] (EE) 4: /nix/store/8lfqzlmg0cddfz9j22050mcmw34is7jc-xorg-server-21.1.16/bin/X (AddScreen+0xd7) [0x4473c7]
[    19.086] (EE) 5: /nix/store/8lfqzlmg0cddfz9j22050mcmw34is7jc-xorg-server-21.1.16/bin/X (InitOutput+0x27b) [0x48d15b]
[    19.086] (EE) 6: /nix/store/8lfqzlmg0cddfz9j22050mcmw34is7jc-xorg-server-21.1.16/bin/X (dix_main+0x190) [0x44b390]
[    19.086] (EE) 7: /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/libc.so.6 (__libc_start_call_main+0x7e) [0x7f7ae438e1fe]
[    19.086] (EE) 8: /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66/lib/libc.so.6 (__libc_start_main+0x89) [0x7f7ae438e2b9]
[    19.086] (EE) 9: /nix/store/8lfqzlmg0cddfz9j22050mcmw34is7jc-xorg-server-21.1.16/bin/X (_start+0x25) [0x433245]
[    19.086] (EE)
[    19.086] (EE) Segmentation fault at address 0x0
[    19.086] (EE)
Fatal server error:
[    19.086] (EE) Caught signal 11 (Segmentation fault). Server aborting
```

The full log file is [here](https://gist.github.com/nipsy/45ab3ff0021d72f4e56b6d8ec3d84639). 

The only super relevant X related configuration on my end hasn't changed:

```
virtualisation.virtualbox.guest.enable = true;

services = {
  displayManager.defaultSession = "xsession";
  libinput.enable = true;
  picom.enable = true;
  xserver = {
    displayManager.lightdm = {
      enable = true;
      extraSeatDefaults = ''greeter-hide-users=true'';
    };

    displayManager.session = [
      {
        manage = "desktop";
        name = "xsession";
        start = ''exec $HOME/.xsession'';
      }
    ];

    enable = true;
    videoDrivers = lib.mkForce [ "vmware" "virtualbox" "modesetting" ];
    xkb.layout = "us";
    xkb.options = "caps:super,compose:ralt";
  };
};
```

VBoxSVGA seems to be working for the most part in the meantime.  Although I'm fairly certain VMSVGA is still the preferred option here, so I imagine other folks will run into this potentially.  I should also clarify I don't have the "Use 3D acceleration" option checked for the display in the VirtualBox settings either.

### Steps to reproduce

1. Install NixOS as VirtualBox guest.
2. Try to use the preferred VMSVGA display option in VirtualBox for the Linux guest.

### Expected behaviour

It should work without segfaulting as it did a week or so back.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`
```

### Notify maintainers

@svanderburg @FriedrichAltheide 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390737

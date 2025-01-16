From: "Judafa" <Judafa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/Nvidia: Cant use GPU in a X session
Date: Thu, 16 Jan 2025 21:48:48 +0000
Message-ID: <374387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374387
X-GitHub-Login: Judafa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Hello everyone, it's been two days trying to solve my problem, but no luck so far! I have problems on a fresh install with a minimum configuration, so I must not be an isolated case.

I just got a new Lenovo Thinkpad P1 and want to run NixOS on it since it's my new favorite distro. Overall, I met three problems ranked in importance order:
1. I could not use the GPU and an X session together.
    Only GPU + Wayland worked.
2. The Computer randomly crashes. Either logout, or full black screen.
    Crashes are more frequent when I use emacs :( 
3. Visual glitches, mostly the mouse that does not get erased. Also some windows that disappear


I have NixOS in its Gnome version. My material:
- Lenovo Thinkpad P1
- Intel Corporation Meteor Lake-P [Intel Arc Graphics] (rev 08)
- NVIDIA Corporation AD107GLM [RTX 2000 Ada Generation Laptop GPU] (rev a1)

A summary of my journey so far.
I applied the official guidelines to have an Nvidia card running (https://nixos.wiki/wiki/Nvidia) and added the following snippet to my configuration.nix:
```
 # Enable OpenGL
  hardware.graphics = {
    enable = true;
  };
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    
    prime = {
    	offload.enable = true;
	# Make sure to use the correct Bus ID values for your system!
	intelBusId = "PCI:0:2:0";
	nvidiaBusId = "PCI:1:0:0";
        # amdgpuBusId = "PCI:54:0:0"; For AMD GPU
    };
  };
```

After switch and reboot, my GPU worked properly in the Gnome Wayland session. But now it has become impossible to log in a X session. I tried Gnome X, Xmonad, Gnome-flashback: I'm either back to the login screen or my computer crashes with a black screen.

Many people have similar problem, but I could not make them work (either because it doesnt work, or because I dont understand them). Overall, it was advised to either use the beta or production drivers from Nvidia, or to downgrade the Linus kernel
https://discourse.nixos.org/t/cannot-get-x11-server-to-work-on-fresh-install/18269/7
no luck with that. As advised in the same ressource, I tried downgrading the kernel with
```
boot.kernelPackages = pkgs.linuxPackages_5_15;
```
but my laptop will freeze at boot time or crash if I switch to it.

I tried using the preconfigured setup for my laptop at nixos-hardware 
https://github.com/NixOS/nixos-hardware
but no difference.

Any ideas ? :)




### Steps to reproduce

1. On a Lenovo Thinkpad P1, install Nixos 24.11 stable with Gnome as a DM.
2. As explained in the Nvidia wiki (https://nixos.wiki/wiki/Nvidia), add the following snippet to your configuration.nix:
  ```
 # Enable OpenGL
  hardware.graphics = {
    enable = true;
  };
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    
    prime = {
    	offload.enable = true;
	# Make sure to use the correct Bus ID values for your system!
	intelBusId = "PCI:0:2:0";
	nvidiaBusId = "PCI:1:0:0";
        # amdgpuBusId = "PCI:54:0:0"; For AMD GPU
    };
  };
```
3. switch, reboot. It is not possible to log in a X session (I tried Gnome X, xmonad, gnome-flashback)

### Expected behaviour

Being able to log in a X session

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11.713184.e24b4c09e963`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/374387

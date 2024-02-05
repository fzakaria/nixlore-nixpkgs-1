From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia UVM not being loaded
Date: Mon, 05 Feb 2024 04:48:52 +0000
Message-ID: <286028.c1926226317@nixpkgs.nixlore.dev>
In-Reply-To: <286028@nixpkgs.nixlore.dev>
References: <286028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286028#issuecomment-1926226317
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> cat /etc/modprobe.d/nixos.conf 
blacklist ip_tables
blacklist nouveau
blacklist nvidiafb


softdep nvidia post: nvidia-uvm
```

```
> nix run .#inputs.nixpkgs.legacyPackages.x86_64-linux.nix-info -- -m
warning: Git tree '/home/dbe/dotfiles' is dirty
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05.20240127.c002c6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```
> lsmod | rg nvidia
nvidia_drm            102400  10
drm_kms_helper        192512  1 nvidia_drm
nvidia_modeset       1335296  19 nvidia_drm
video                  65536  2 asus_wmi,nvidia_modeset
nvidia_uvm           1540096  0
nvidia              56221696  301 nvidia_uvm,nvidia_modeset
drm                   581632  14 drm_kms_helper,nvidia,nvidia_drm
backlight              24576  4 video,asus_wmi,drm,nvidia_modeset
firmware_class         49152  12 btrtl,snd_hda_intel,xhci_pci_renesas,btmtk,snd_sof,nvidia,btintel,btbcm,iwlwifi,btusb,cfg80211,drm
```

Seems to work for me?

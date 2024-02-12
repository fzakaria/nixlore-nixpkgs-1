From: "ac130kz" <ac130kz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia UVM not being loaded
Date: Mon, 12 Feb 2024 18:44:34 +0000
Message-ID: <286028.c1939327307@nixpkgs.nixlore.dev>
In-Reply-To: <286028@nixpkgs.nixlore.dev>
References: <286028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286028#issuecomment-1939327307
X-GitHub-Login: ac130kz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UVM driver often loads only after a long delay for me. I also have HW video acceleration dropping back to EGL backend from the direct vaapi nvdec driver, could it be related? On Arch I have all of the Nvidia's drivers loaded at once, that seems to work fine. I'll try to do the same on NixOS.
```
[  738.031825] nvidia-uvm: Loaded the UVM driver, major device number 238.
```

```
nvidia_uvm           1757184  0
nvidia_drm            118784  21
nvidia_modeset       1847296  5 nvidia_drm
nvidia               8949760  522 nvidia_uvm,nvidia_modeset
drm_kms_helper        253952  1 nvidia_drm
video                  73728  1 nvidia_modeset
ecc                    40960  1 nvidia
drm                   770048  16 drm_kms_helper,nvidia,nvidia_drm
backlight              28672  3 video,drm,nvidia_modeset
firmware_class         53248  8 r8169,ccp,snd_hda_intel,xhci_pci_renesas,nvidia,iwlwifi,cfg80211,drm
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.16, NixOS, 24.05 (Uakari), 24.05pre582649.d934204a0f8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

From: "keirlawson" <keirlawson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia UVM not being loaded
Date: Mon, 05 Feb 2024 12:45:18 +0000
Message-ID: <286028.c1926919564@nixpkgs.nixlore.dev>
In-Reply-To: <286028@nixpkgs.nixlore.dev>
References: <286028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286028#issuecomment-1926919564
X-GitHub-Login: keirlawson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nixos-version
23.11.3496.a77ab169a83a (Tapir)
```
```
❯ lsmod | rg nvidia                                                  
nvidia_drm            102400  25
drm_kms_helper        192512  4 drm_display_helper,amdgpu,nvidia_drm
nvidia_modeset       1474560  7 nvidia_drm
video                  65536  3 asus_wmi,amdgpu,nvidia_modeset
nvidia               7708672  204 nvidia_modeset
ecc                    40960  1 nvidia
drm                   581632  25 gpu_sched,drm_kms_helper,drm_display_helper,nvidia,drm_buddy,amdgpu,drm_ttm_helper,nvidia_drm,ttm
backlight              24576  6 video,drm_display_helper,asus_wmi,amdgpu,drm,nvidia_modeset
firmware_class         49152  12 r8169,ccp,snd_hda_intel,xhci_pci_renesas,drm_display_helper,nvidia,amdgpu,mt7921_common,mt76x2u,mt76_connac_lib,cfg80211,drm
```

I note we are on different NixOS versions, so wonder if its just with stable that its broken?

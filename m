From: "MrMonotone" <MrMonotone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Tue, 05 Mar 2024 11:31:49 +0000
Message-ID: <279789.c1978552055@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-1978552055
X-GitHub-Login: MrMonotone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am running from ZFS on top of LUKS and it works just fine and should not interfere with setting up displays. The configuration is part of initrd/unencrypted boot partition and kernel boot parameters, so it is activated long before decrypting disks

The only reason why I think this is because the display loses output right when it requests my password but it shows loading the nouveau in the initrd etc. I think it might have to deal with interactions with the efifb driver?

> 1. Are you sure you have 2014 batch of Asus PG278Q monitor?

I believe so
```
  Model name............... ROG PG278Q
  Windows description...... Generic PnP Monitor
  Manufacturer............. Asus
  Manufacture date......... 2014, ISO week 39
  Filter driver............ None
```
I extracted this from my windows install. I have the rest of the information if I might need a custom edid. I think I would need help to figure that out.
> 3. You seem to have nvidia card, the specific configuration I have works for AMD GPU. For AMD forcing `e` skips the failing code path in the driver as per [the linked issue](https://gitlab.freedesktop.org/drm/amd/-/issues/615#note_1987392), but you might have to locate and tweak something else for nvidia (or even noveau specifically).

From my understanding the function referenced, drm_get_edid, is from the drm source. I believe that both amd and nouveau use this code because they both are part of the drm source tree. 

https://gitlab.freedesktop.org/drm/nouveau/-/blob/nouveau-next/drivers/gpu/drm/nouveau/nouveau_connector.c#L588

Is where it is called followed by the error:

https://gitlab.freedesktop.org/drm/nouveau/-/blob/nouveau-next/drivers/gpu/drm/nouveau/nouveau_connector.c#L592

Since you have spent more time on this would you mind advising me on what I could try? Also, how would I go about reporting this appropriately because it seems like no longer just an amd tree issue.

From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva segmentation faults on wayland
Date: Sat, 30 Mar 2024 21:37:45 +0000
Message-ID: <299818.c2028474819@nixpkgs.nixlore.dev>
In-Reply-To: <299818@nixpkgs.nixlore.dev>
References: <299818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299818#issuecomment-2028474819
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
    opengl = {
      enable = true;
      extraPackages = with pkgs; [ libvdpau-va-gl vaapiVdpau intel-media-driver ];
    };
```

The issue appears related to the presence of a  DisplayLink (not Port) device.
```console
~ master*
❯ ls /dev/dri
by-path  card0  card1  renderD128

~ master*
❯ echo $WLR_DRM_DEVICES
/dev/dri/card0:/dev/dri/card1
```

When the device is not present, or not present at `sway` startup then `vainfo` works correctly. This did work correctly until a recent update (perhaps 3/4 weeks since I updated.)

I will try and rollback a few packages to see if I can find the trigger, but would appreciate any suggestions.

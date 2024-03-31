From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva segmentation faults on wayland
Date: Sun, 31 Mar 2024 01:50:35 +0000
Message-ID: <299818.c2028525886@nixpkgs.nixlore.dev>
In-Reply-To: <299818@nixpkgs.nixlore.dev>
References: <299818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299818#issuecomment-2028525886
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just closing out for any one in the future, I think the root cause was the (allowed) renumbering of the `/dev/dri` devices.

I had been using the [patch](https://gitlab.freedesktop.org/wlroots/wlroots/-/issues/1823) that allows renderless evdi devices to use the main renderer of the host system, as you can see it contains a hardcoded `card0` reference. In addition, one needs to set
`WLR_DRM_DEVICES = "/dev/dri/card0:/dev/dri/card1` to 'encourage' sway to use both 'cards'.

I resolved the issue by updating the patch to use `renderD128` by default, and by no longer setting `WLR_DRM_DEVICES`.

```nix
overlays = [
  (final: prev: {
    wlroots_0_17 = prev.wlroots_0_17.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [
        (prev.fetchpatch {
          url = "https://gist.githubusercontent.com/hughobrien/7879f1faeab354dbc07a8af2f053e715/raw/9155431b6c30d1ab92898238e050c75764ecbe0e/DisplayLink.patch";
          hash = "sha256-VUAoYgEs4A2T3bVOf5dRHZq+a9FRimU12ndBMEESw/M=";
        })
      ];
    });
  })
];
```

Apologies for the noise Sandro.

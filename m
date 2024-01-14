From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bcachefs: update comments, release-notes, only use IFS for bcachefs, update bcachefs-tools and module
Date: Sun, 14 Jan 2024 13:21:47 +0000
Message-ID: <279852.rc1451732856@nixpkgs.nixlore.dev>
In-Reply-To: <279852.patch.5a06c7fc22d6@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev> <279852.patch.5a06c7fc22d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852#discussion_r1451732856
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -19,21 +20,38 @@
> [...]
> +    })
> +  ];
> +
> +  # FIXME: Is this a bug or a nix-ism?
> +  # Tries to install to the 'systemd-minimal' and 'udev' nix installation paths
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace "\$(shell \$(PKG_CONFIG) --variable=systemdsystemunitdir systemd)" "$out/lib/systemd/system" \

Make allows usually variables to be overridden like this:

```
installFlags = [ 
  "PKGCONFIG_SERVICEDIR=$(out)/lib/systemd/system" 
  "PKGCONFIG_UDEVDIR=$(out)/lib/udev"
];
```

This should be more robust than string replacement.
Upstream-wise I would say that usually programs should stick to there configured installation prefix and leave it to the distributor to make sure it ends up in the right place. This also allows easier testing without requiring root in general.

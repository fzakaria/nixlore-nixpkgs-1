From: "Person1873" <Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sun, 10 Nov 2024 06:20:10 +0000
Message-ID: <354700.rc1835597483@nixpkgs.nixlore.dev>
In-Reply-To: <354700.rc1835391067@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev> <354700.rc1835391067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#discussion_r1835597483
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlmsg/README.md b/pkgs/by-name/dw/dwlmsg/README.md
> @@ -0,0 +1,16 @@
> [...]
> +    patches = [ (fetchpatch {
> +        url = "https://codeberg.org/dwl/dwl-patches/raw/commit/d235f0f88ed069eca234da5a544fb1c6e19f1d33/patches/ipc/ipc.patch";
> +        sha256 = "sha256-c5225c483aa6217700d2649dd7f67478e2f5f0b60610cc3d0cc0ebedd8356fdf";
> +      })
> +      ];
> +      }))
> +    ];
> +```

_I'll repost my responses here & remove them from below as email responses don't work properly._

There is already another package in the repo that relies on the same patch being in place "dwlb"

Perhaps we should raise an issue on the dwl package to include this patch as an option, since it's on their todo list anyway. 

The don't ship it link doesn't really apply here as DWL & subsequent related packages are based on the suckless philosophy, where applying patches is just part of the configuration.

Thankfully nix provides us a mechanism for doing this & still maintaining reproducible builds.

Unfortunately it does require users of these packages to understand how to apply patches via overrideAttrs.

Refer to https://codeberg.org/dwl/dwl-patches

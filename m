From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.26.2 -> 1.27.0
Date: Tue, 10 Dec 2024 05:03:45 +0000
Message-ID: <358633.rc1877315150@nixpkgs.nixlore.dev>
In-Reply-To: <358633.patch.1d5d531429ad@nixpkgs.nixlore.dev>
References: <358633@nixpkgs.nixlore.dev> <358633.patch.1d5d531429ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358633#discussion_r1877315150
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
> @@ -31,6 +31,18 @@ stdenv.mkDerivation (finalAttrs: {
>        inherit swaybg;
>      })
>  
> +    # libinput-1.27 support:
> +    #   https://github.com/swaywm/sway/pull/8470
> +    (fetchpatch {
> +      name = "libinput-1.27-p1.patch";
> +      url = "https://github.com/swaywm/sway/commit/c8ea30122a0346ebf9959db194a78c8f677b2e0d.patch";

```suggestion
      url = "https://github.com/swaywm/sway/commit/bbadf9b8b10d171a6d5196da7716ea50ee7a6062.patch";
```
This have been merged and have in-tree commits now. We should probably use those instead

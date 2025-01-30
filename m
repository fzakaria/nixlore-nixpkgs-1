From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-unwrapped: 1.10 -> 1.10.1
Date: Thu, 30 Jan 2025 22:34:47 +0000
Message-ID: <377055.rc1936381984@nixpkgs.nixlore.dev>
In-Reply-To: <377055.rc1929835570@nixpkgs.nixlore.dev>
References: <377055@nixpkgs.nixlore.dev> <377055.rc1929835570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377055#discussion_r1936381984
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
> @@ -13,36 +13,22 @@
> [...]
> -      src = ./fix-paths.patch;
> +    (replaceVars ./fix-paths.patch {
>        inherit swaybg;
>      })
> -
> -    # libinput-1.27 support:
> -    #   https://github.com/swaywm/sway/pull/8470
> -    (fetchpatch {

I believe not, as it's a breaking change, that sets `enabled_sticky` as the default.

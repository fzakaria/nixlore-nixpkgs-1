From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-unwrapped: 1.10 -> 1.10.1
Date: Sun, 26 Jan 2025 18:07:41 +0000
Message-ID: <377055.rc1929835570@nixpkgs.nixlore.dev>
In-Reply-To: <377055.patch.e42a2af3f2fd@nixpkgs.nixlore.dev>
References: <377055@nixpkgs.nixlore.dev> <377055.patch.e42a2af3f2fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377055#discussion_r1929835570
X-GitHub-Login: Guanran928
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

Upstream didn't backport the first patch, should we keep this one?

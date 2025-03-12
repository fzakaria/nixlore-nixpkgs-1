From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux/common-config: Adjust some options unavailable on i686
Date: Wed, 12 Mar 2025 01:47:31 +0000
Message-ID: <384588.rc1990402283@nixpkgs.nixlore.dev>
In-Reply-To: <384588.patch.02333bc7d57f@nixpkgs.nixlore.dev>
References: <384588@nixpkgs.nixlore.dev> <384588.patch.02333bc7d57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384588#discussion_r1990402283
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -111,9 +111,7 @@ let
>      inherit lib stdenv version;
>      rustAvailable =
>        lib.any (lib.meta.platformMatch stdenv.hostPlatform) rustc.targetPlatforms
> -      && lib.all (p: !lib.meta.platformMatch stdenv.hostPlatform p) rustc.badTargetPlatforms
> -      # Known to be broken: https://lore.kernel.org/lkml/31885EDD-EF6D-4EF1-94CA-276BA7A340B7@kernel.org/T/
> -      && !(stdenv.hostPlatform.isRiscV && stdenv.cc.isGNU);
> +      && lib.all (p: !lib.meta.platformMatch stdenv.hostPlatform p) rustc.badTargetPlatforms;

This is just `availableOn` now, right?

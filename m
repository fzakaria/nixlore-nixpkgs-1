From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Sun, 22 Nov 2026 08:01:30 +0000
Message-ID: <587564.rc4657270493@nixpkgs.nixlore.dev>
In-Reply-To: <587564.rc4650207030@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev> <587564.rc4650207030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#discussion_r4657270493
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122080130._4Cx76UR3xFSa54aqHIW-icpwCUOCTnUuqaCqbs9oyw@z>

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -160,6 +160,10 @@ lib.makeOverridable (
>  
>      withRust = ((configfile.moduleStructuredConfig.settings.RUST or { }).tristate or null) == "y";
>  
> +    # `CONFIG_MODULES` is enabled by almost all `*defconfig`s, so unless
> +    # explicitly disabled, assume that it is enabled.
> +    withModules = ((configfile.moduleStructuredConfig.settings.MODULES or { }).tristate or null) != "n";

I used `withModules` since it is similar to `withRust`. But I don't have a preference either way. Force pushed with your suggested change.

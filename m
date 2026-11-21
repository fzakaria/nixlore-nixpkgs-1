From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Sat, 21 Nov 2026 03:04:18 +0000
Message-ID: <587564.rc4650207030@nixpkgs.nixlore.dev>
In-Reply-To: <587564.patch.fce24b98c8af@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev> <587564.patch.fce24b98c8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#discussion_r4650207030
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121030418.SewsTXVSVfc9bUEulJF2RoqEgSMIP93v1stwh1ZbUY4@z>

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -160,6 +160,10 @@ lib.makeOverridable (
>  
>      withRust = ((configfile.moduleStructuredConfig.settings.RUST or { }).tristate or null) == "y";
>  
> +    # `CONFIG_MODULES` is enabled by almost all `*defconfig`s, so unless
> +    # explicitly disabled, assume that it is enabled.
> +    withModules = ((configfile.moduleStructuredConfig.settings.MODULES or { }).tristate or null) != "n";

Why introduce withModules instead of reusing isModular? 

```suggestion
    isModular = ((configfile.moduleStructuredConfig.settings.MODULES or { }).tristate or null) != "n";
```

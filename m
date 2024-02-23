From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Fri, 23 Feb 2024 07:02:13 +0000
Message-ID: <282377.rc1500270045@nixpkgs.nixlore.dev>
In-Reply-To: <282377.rc1499131880@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev> <282377.rc1499131880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#discussion_r1500270045
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -23,51 +23,102 @@ in
> [...]
> +    let
> +      configPackages = cfg.configPackages
> +          ++ lib.optional (!pwUsedForAudio) nixosConfigPkg
> +          ++ lib.optionals config.services.pipewire.systemWide [ systemwideConfigPkg systemwideBluetoothConfigPkg ];
>  
> -    environment.etc."wireplumber/main.lua.d/80-nixos.lua" = lib.mkIf (!pwUsedForAudio) {
> -      text = ''
> +      nixosConfigPkg = pkgs.writeTextDir "share/wireplumber/main.lua.d/80-nixos.lua" ''

I've changed the name of this config file / config package variable to `pw-not-for-audio`/`pwNotForAudio`. Hopefully that is a more descriptive name. Just "nixos" was indeed a somewhat unhelpful name for the file/variable. Thanks for pointing that out.

In case you're not happy with the new name just yet, I'd appreciate some hint at what you want from the name / perhaps a suggestion.

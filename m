From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Thu, 22 Feb 2024 11:56:40 +0000
Message-ID: <282377.rc1499131880@nixpkgs.nixlore.dev>
In-Reply-To: <282377.patch.e722c5616095@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev> <282377.patch.e722c5616095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#discussion_r1499131880
X-GitHub-Login: K900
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

Not a big fan of the name here. Maybe rename the variable and also the file?

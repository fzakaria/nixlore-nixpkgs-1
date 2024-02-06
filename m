From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mautrix-discord: init
Date: Tue, 06 Feb 2024 07:41:47 +0000
Message-ID: <284421.rc1479337307@nixpkgs.nixlore.dev>
In-Reply-To: <284421.patch.803085133bdb@nixpkgs.nixlore.dev>
References: <284421@nixpkgs.nixlore.dev> <284421.patch.803085133bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284421#discussion_r1479337307
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,157 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +
> +      preStart = ''
> +        # Generate the appservice's registration file if absent
> +        if [ ! -f '${registrationFile}' ]; then
> +          ${cfg.package}/bin/mautrix-discord \

`${lib.getExe cfg.package}` would be nice.

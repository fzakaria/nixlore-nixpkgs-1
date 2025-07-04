From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: add `environmentFile` option
Date: Fri, 04 Jul 2025 13:29:51 +0000
Message-ID: <421759.rc2185381047@nixpkgs.nixlore.dev>
In-Reply-To: <421759.rc2185230933@nixpkgs.nixlore.dev>
References: <421759@nixpkgs.nixlore.dev> <421759.rc2185230933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421759#discussion_r2185381047
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -246,7 +270,16 @@ in
> [...]
> +        ExecStartPre = [
> +          "umask 077"
> +          ''
> +            ${pkgs.envsubst}/bin/envsubst \
> +              -i ${configFile} \
> +              -o ${cfg.dataDir}/monerod.conf
> +          ''
> +        ];

This won't quite work, since it's can't be in the serviceConfig section, but I did do it this way, just had to move the `preStart` attribute one block out.

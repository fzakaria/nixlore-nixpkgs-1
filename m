From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monero: add an option to use ip ban-list
Date: Sat, 31 May 2025 09:30:59 +0000
Message-ID: <412522.rc2117626518@nixpkgs.nixlore.dev>
In-Reply-To: <412522.patch.1ffc90428447@nixpkgs.nixlore.dev>
References: <412522@nixpkgs.nixlore.dev> <412522.patch.1ffc90428447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412522#discussion_r2117626518
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -222,10 +243,14 @@ in
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>  
> +      preStart = lib.optionalString cfg.banlist.enable ''
> +        ${lib.getExe pkgs.curl} -fSL ${cfg.banlist.url} -o ${cfg.dataDir}/banlist.txt

I don't think this is a good idea: it's not reproducible and you would end up downloading this file every time the daemon is restarted. I would just expose `banlist` as a filepath option and if the user wants to download a file they can use `fetchurl` to do so.

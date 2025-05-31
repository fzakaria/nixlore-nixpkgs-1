From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monero: add an option to use ip ban-list
Date: Sat, 31 May 2025 09:33:05 +0000
Message-ID: <412522.rc2117627169@nixpkgs.nixlore.dev>
In-Reply-To: <412522.rc2117626518@nixpkgs.nixlore.dev>
References: <412522@nixpkgs.nixlore.dev> <412522.rc2117626518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412522#discussion_r2117627169
X-GitHub-Login: surfaceflinger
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

good idea tbh

From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monero: add an option to use ip ban-list
Date: Sat, 31 May 2025 11:06:00 +0000
Message-ID: <412522.rc2117710053@nixpkgs.nixlore.dev>
In-Reply-To: <412522.rc2117626518@nixpkgs.nixlore.dev>
References: <412522@nixpkgs.nixlore.dev> <412522.rc2117626518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412522#discussion_r2117710053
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

Found a mirror on GitHub which I linked in example, would you prefer an example url there not pointing to any repository?

I guess it's better than linking to xmr.pm since it'll be versioned on git and hashes won't become invalid over time, it also suggests a source that's viable to be used as a flake input to have "autoupdate" on `nix flake update`

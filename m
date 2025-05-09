From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Fri, 09 May 2025 13:37:25 +0000
Message-ID: <404871.rc2081717073@nixpkgs.nixlore.dev>
In-Reply-To: <404871.patch.136d3d5cb1ac@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev> <404871.patch.136d3d5cb1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#discussion_r2081717073
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,324 @@
> [...]
> +        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
> +          | .[0].appservice.hs_token = .[1].hs_token
> +          | .[0]' \
> +          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
> +        mv '${settingsFile}.tmp' '${settingsFile}'
> +
> +        umask $old_umask
> +      '';

So, the other option here is to do an envsubst like I'm trying to do in the meowlnir service: https://github.com/NixOS/nixpkgs/pull/389114/files#diff-f4f9ef04020c1a34e25e3c790873c1b5fa8cf6576cbcad5f1de2d6230be3ae59R210-R225

The benefit is that it makes it easy to use the as_token for double-puppetting (https://docs.mau.fi/bridges/general/double-puppeting.html#automatically)

(https://github.com/nevarro-space/infrastructure/blob/master/nixos/modules/services/matrix/mautrix-discord.nix is what I'm using for context)

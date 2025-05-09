From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Fri, 09 May 2025 14:03:55 +0000
Message-ID: <404871.rc2081763035@nixpkgs.nixlore.dev>
In-Reply-To: <404871.rc2081717073@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev> <404871.rc2081717073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#discussion_r2081763035
X-GitHub-Login: Mistyttm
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

Do you mind if I adapt your implementation then?

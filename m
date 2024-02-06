From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mautrix-discord: init
Date: Tue, 06 Feb 2024 07:42:36 +0000
Message-ID: <284421.rc1479338041@nixpkgs.nixlore.dev>
In-Reply-To: <284421.patch.803085133bdb@nixpkgs.nixlore.dev>
References: <284421@nixpkgs.nixlore.dev> <284421.patch.803085133bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284421#discussion_r1479338041
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,157 @@
> [...]
> +            --registration '${registrationFile}' \
> +            --generate-registration
> +        fi
> +
> +        old_umask=$(umask)
> +        umask 0177
> +        # Extract the AS and HS tokens from the registration and add them to the settings file
> +        ${pkgs.yq}/bin/yq -y ".appservice.as_token = $(${pkgs.yq}/bin/yq .as_token ${registrationFile}) | .appservice.hs_token = $(${pkgs.yq}/bin/yq .hs_token ${registrationFile})" ${settingsFile} > ${runtimeSettingsFile}

similarly `lib.getExe` would be better here, especially if `yq` already has `meta.mainProgram` set.

From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-meta: Update config to 0.4 format
Date: Sun, 22 Sep 2024 07:46:55 +0000
Message-ID: <343606.rc1770048181@nixpkgs.nixlore.dev>
In-Reply-To: <343606.rc1769669059@nixpkgs.nixlore.dev>
References: <343606@nixpkgs.nixlore.dev> <343606.rc1769669059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343606#discussion_r1770048181
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -83,37 +78,43 @@ in {
> [...]
> +                    delete_outdated_inbound = true;
>                    };
> 
> -                  permissions = {};
> +                  # TODO: This effectively disables encryption. But this is the value provided when a <0.4 config is migrated. Changing it will corrupt the database.
> +                  # https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L24
> +                  # If you wish to encrypt the local database you should set this to an environment variable substitution and reset the bridge or somehow migrate the DB.
> +                  pickle_key = "mautrix.bridge.e2ee";

What about handling this value similarly to what is done for other generated tokens - as_token and hs_token from the registration file? As in - read the config, see if the value is there. If not, do nothing. If yes, store it, and if it is not populated by envsubsting new config, put it to the resulted config.

This way the user won't have to do anything if it's generated. Also it solves the problem with migration, since user has this pickle key in the config, so it will just get copied as it was made from the migrator.

Btw. I have trouble finding answer to this - prior to 0.4 there was no real encryption of the database? If so, that seems to me like users coming from <0.4 are at least not losing anything if their db is still not encrypted.

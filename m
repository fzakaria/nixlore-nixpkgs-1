From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-meta: Update config to 0.4 format
Date: Sat, 21 Sep 2024 22:56:16 +0000
Message-ID: <343606.rc1769669059@nixpkgs.nixlore.dev>
In-Reply-To: <343606.patch.0dcfe7e565e2@nixpkgs.nixlore.dev>
References: <343606@nixpkgs.nixlore.dev> <343606.patch.0dcfe7e565e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343606#discussion_r1769669059
X-GitHub-Login: kevincox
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

The config generator generates this randomly, but the migrator uses a fixed value. I think we could have generated this randomly if we shipped the module update at the same time as the package update but that ship has sailed.

However in addition to this there are two other values that are randomly generated each service start. They are `direct_media.server_key` and `public_media.signing_key`. I haven't yet noticed any effect of not preserving them but I haven't looked into it. I presume that we will want to preserve them in the same way that we currently preserve the `as_token`. (I really hate this state/secrets in config file crap...)

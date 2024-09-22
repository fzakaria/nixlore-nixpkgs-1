From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-meta: Update config to 0.4 format
Date: Sun, 22 Sep 2024 13:35:40 +0000
Message-ID: <343606.rc1770556948@nixpkgs.nixlore.dev>
In-Reply-To: <343606.rc1769669059@nixpkgs.nixlore.dev>
References: <343606@nixpkgs.nixlore.dev> <343606.rc1769669059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343606#discussion_r1770556948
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

I don't think that is the best idea because this information is critical to recover the database. So if the user isn't backing up the config file then it would make backups of the rest of the application state broken. So I think it is best to have some sort of opt-in to ensure that they are aware of what they are doing.

In general I find this application-specific encryption kind of silly, as the key is sitting right next to the DB anyways. Really the only value it would have is if the key isn't stored in the same backups as the database itself. So generating a random key and expecting it to be included in the backup provides very little value over using a fixed key. It also removes the ability for the user to set up a separately stored key that is kept separate from the backup (unless we add extra complexity to support both modes).

So my thought is:

1. If you want to protect the DB you should be using disk encryption and backup encryption.
2. Assuming that you have the above encryption the application-level encryption is almost zero improvement.
3. If you want extra security then you can configure the key yourself and ensure that it doesn't end up in the backups.

So with that the fixed key by default seems pretty reasonable.

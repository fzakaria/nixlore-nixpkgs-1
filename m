From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Thu, 13 Jun 2024 15:49:52 +0000
Message-ID: <309969.rc1638447355@nixpkgs.nixlore.dev>
In-Reply-To: <309969.rc1638373910@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev> <309969.rc1638373910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#discussion_r1638447355
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -59,21 +111,31 @@ in
> [...]
> +      }
> +        # If a custom data directory has been set, then allow the user mealie is
> +        # running as to write to it. This is only necessary when systemd has
> +        # dynamically generated a user to run mealie as. Otherwise, it is a no-op.
> +        #
> +        # Also, unset the state directory, as mealie won't be writing to it when
> +        # a custom data directory is in use.
> +        // lib.mkIf (environment.DATA_DIR != "/var/lib/mealie") {

Good point!

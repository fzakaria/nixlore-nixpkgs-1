From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appservice-discord: allow defining config in multiple places
Date: Sun, 04 Aug 2024 17:37:50 +0000
Message-ID: <317788.rc1703316746@nixpkgs.nixlore.dev>
In-Reply-To: <317788.patch.19992917298c@nixpkgs.nixlore.dev>
References: <317788@nixpkgs.nixlore.dev> <317788.patch.19992917298c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317788#discussion_r1703316746
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/appservice-discord.nix b/nixos/modules/services/matrix/appservice-discord.nix
> @@ -19,8 +19,11 @@ in {
> [...]
>          # TODO: switch to types.config.json as prescribed by RFC42 once it's implemented
> -        type = types.attrs;
> -        apply = recursiveUpdate default;
> +        type = types.attrs // {
> +          merge = loc: foldl' (res: def: recursiveUpdate res def.value) {};
> +          emptyValue = { value = default; };
> +        };
> +

Is this method/fix already in use in other modules in nixpkgs?

Regardless, the use of `recursiveUpdate default` wasn't ideal in the first place.
Now that RFC42 has been accepted for a while and that we have better options,
it might be worth migrating the module to `pkgs.formats.json` instead
(https://nixos.org/manual/nixos/stable/#ex-settings-nix-representable).

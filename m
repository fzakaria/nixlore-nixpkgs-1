From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 26 Nov 2024 15:47:55 +0000
Message-ID: <332699.rc1858793123@nixpkgs.nixlore.dev>
In-Reply-To: <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1858793123
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/merchant.nix b/nixos/modules/services/finance/taler/merchant.nix
> @@ -0,0 +1,109 @@
> [...]
> +          # TODO: do we want this to be a sub-attribute or only define the merchant set of options here
> +          merchant = {
> +            DB = lib.mkOption {
> +              type = lib.types.str;
> +              internal = true;
> +              default = "postgres";
> +              description = "Plugin to use for the database.";
> +            };

Another option, if you dont want users to set this. Is to just configure it in `config`.

```
config.services.taler.merchant.settings.DB = "postgres";
```

This will just set the option with a high priority level, and if a user tries to  override it will error out unless they use `lib.mkForce` or similar. I think that's what you want here.

From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Wed, 25 Jun 2025 15:31:34 +0000
Message-ID: <419494.rc2167019038@nixpkgs.nixlore.dev>
In-Reply-To: <419494.patch.372b488313b6@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.patch.372b488313b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2167019038
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dsym.nix b/nixos/modules/programs/dsym.nix
> @@ -0,0 +1,59 @@
> [...]
> +      type = lib.types.str;
> +      example = "https://github.com/username/dotfiles";
> +      description = "The URL to your dotfile Git repository.";
> +    };
> +
> +    dotfilePath = lib.mkOption {
> +      type = lib.types.path;
> +      default = "/home/${config.users.users.${config.users.defaultUser}.name}/.config/";

```suggestion
      default = "${config.users.users.${config.users.defaultUser}.home}/.config/";
```

Same goes for the `dsymPath` option below.

From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Mon, 22 Jul 2024 12:02:14 +0000
Message-ID: <328713.rc1686437833@nixpkgs.nixlore.dev>
In-Reply-To: <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1686437833
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -1,75 +1,76 @@
> [...]
> +          The user will automatically be created, if this option is set to a non-null value.
> +        '';
> +      };
> +
> +      group = lib.mkOption {
> +        type = with types; nullOr str;
> +        default = cfg.user;
> +        defaultText = literalExpression "services.ollama.user";

Since `models.defaultText` is set to `"\${config.services.ollama.home}/models";`, shouldn't this be `"config.services.ollama.user"` instead? Otherwise neither of them should have the `config.` prefix.

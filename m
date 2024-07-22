From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Mon, 22 Jul 2024 01:13:20 +0000
Message-ID: <328713.rc1685859144@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685848851@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685848851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685859144
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -1,75 +1,76 @@
> [...]
>          '';
>        };
> +
>        models = lib.mkOption {
>          type = types.str;
> -        default = "%S/ollama/models";
> +        default = "${cfg.home}/models";
> +        defaultText = literalExpression "\${config.ervices.ollama.home}/models";

@emilazy  As far as I understand, `literalExpression` simply renders strings as-is, but without the quotes that it adds by default. So using `literalExpression` with internal quotes is simply doing the same thing as not using `literalExpression` at all, but with extra steps (added complexity and cognitive overhead).

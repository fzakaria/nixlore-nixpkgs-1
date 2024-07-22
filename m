From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Mon, 22 Jul 2024 01:07:23 +0000
Message-ID: <328713.rc1685857196@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685848851@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685848851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685857196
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

@mweinelt Indeed, I prefer showing it as interpolation, I was simply expanding on potential options.

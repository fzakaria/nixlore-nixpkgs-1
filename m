From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 01:04:01 +0000
Message-ID: <328713.rc1685566934@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685527504@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685527504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685566934
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -11,22 +11,47 @@ in
> [...]
> +        type = with types; nullOr str;
> +        default = cfg.user;
> +        defaultText = literalExpression "services.ollama.user";
> +        example = "ollama";
> +        description = ''
> +          Group under which to run ollama. Only used when `services.ollama.user` is set.
> +        '';
> +      };

I think in most cases where this is not desirable, DynamicUser is just left off.

There aren't really options out there that toggle it: https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=dynamicuser

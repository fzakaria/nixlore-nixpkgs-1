From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sat, 20 Jul 2024 22:32:02 +0000
Message-ID: <328713.rc1685545348@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685527504@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685527504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685545348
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

https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=.sandbox

That's frankly not a good nor common name for that kind of thing.

I think giving "ollama" as an example is good enough. I'm fine with creating the users if they are not null.

From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 00:05:34 +0000
Message-ID: <328713.rc1685554535@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685527504@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685527504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685554535
X-GitHub-Login: abysssol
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

The name can be changed (maybe just to `dynamicUser`), but I feel like having to manually set a name for the service's user is a worse user experience than just setting a boolean option, and unnecessarily complex for the end goal (enabling/disabling dynamic user and filesystem sandboxing).

Maybe I'm just missing something though; if you can, please explain the benefits of manually setting the user and group names.

From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 00:56:36 +0000
Message-ID: <328713.rc1685563226@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685527504@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685527504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685563226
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

I've never seen it before. But even if it is a well established convention, conventions should only be kept when there is a benefit to doing so, which I don't see here. Is there some circumstance where changing the name of the service's user or group is useful or necessary? If not, then what benefit could there be in requiring the user to specify the name, instead of simply toggling the features that are necessary for their workflow?

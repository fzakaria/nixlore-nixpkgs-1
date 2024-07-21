From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 08:15:58 +0000
Message-ID: <328713.rc1685678873@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685527504@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685527504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685678873
X-GitHub-Login: emilazy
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

> Is there some circumstance where changing the name of the service's user or group is useful or necessary?

It’s useful if you need the service to run as an existing user that also has access to other things the service will integrate with.

I don’t know if that’s relevant in this case, but e.g. perhaps you want to have your web app in the same group as the service so that it can access generated files. This comes up often with ACME certificate generation, for instance.

I agree that this pattern is very common and reasonable to use when possible. If there’s no reason to ever twiddle these settings, then `DynamicUser` should simply be unconditional instead.

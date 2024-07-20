From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sat, 20 Jul 2024 19:54:53 +0000
Message-ID: <328713.rc1685527504@nixpkgs.nixlore.dev>
In-Reply-To: <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685527504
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

Is it necessarily a good idea to make the users specify the user and group? Shouldn't they be defined separately, maybe still using the `sandbox` option to specify when to use them?

Something like
``` nix
users = lib.mkIf (cfg.sandbox == false) {
  users.ollama.isSystemUser = true;
  users.ollama.group = "ollama";
  groups.ollama = {};
};
systemd.services.ollama = {
  # omitted
  serviceConfig = (if cfg.sandbox then {
    DynamicUser = true;
  } else {
    User = "ollama";
    Group = "ollama";
  });
  # omitted
};
```

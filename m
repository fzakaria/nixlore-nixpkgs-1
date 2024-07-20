From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sat, 20 Jul 2024 18:18:27 +0000
Message-ID: <328713.rc1685514242@nixpkgs.nixlore.dev>
In-Reply-To: <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685514242
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -11,22 +11,47 @@ in
> [...]
> +          Group under which to run ollama. Only used when `services.ollama.user` is set.
> +        '';
> +      };
> +
>        home = lib.mkOption {
>          type = types.str;
>          default = "%S/ollama";
> +        defaultText = "/var/lib/ollama";

TIL, thanks !

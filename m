From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 21:22:38 +0000
Message-ID: <328713.rc1685814245@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685813015@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685813015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685814245
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -1,71 +1,72 @@
> [...]
> +          The group will automatically be created, if this option is set to a non-null value.
> +        '';
> +      };
> +
>        home = lib.mkOption {
>          type = types.str;
> -        default = "%S/ollama";
> +        default = "/var/lib//ollama";

Because I reuse `home` for `users.users.<name>.home` and the format string is specific to the systemd unit.

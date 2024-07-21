From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 22:13:56 +0000
Message-ID: <328713.rc1685821731@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685820971@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685820971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685821731
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -159,12 +169,64 @@ in
> [...]
>          HSA_OVERRIDE_GFX_VERSION = lib.mkIf (cfg.rocmOverrideGfx != null) cfg.rocmOverrideGfx;
>        };
> -      serviceConfig = {
> +      serviceConfig = lib.optionalAttrs staticUser {
> +        User = cfg.user;
> +        Group = cfg.group;
> +      } // {
> +        DynamicUser = true;

Yes, that works:

> If a statically allocated user or group of the configured name already exists, it is used and no dynamic user/group is allocated.

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=

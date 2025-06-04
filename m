From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: deprecate networking.extraHosts
Date: Wed, 04 Jun 2025 15:32:13 +0000
Message-ID: <413925.rc2126897895@nixpkgs.nixlore.dev>
In-Reply-To: <413925.rc2126889569@nixpkgs.nixlore.dev>
References: <413925@nixpkgs.nixlore.dev> <413925.rc2126889569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413925#discussion_r2126897895
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -1084,14 +1084,12 @@ in
> [...]
> -          ) config.containers
> -        );
> +        networking.hosts = lib.mapAttrs (
> +          name: cfg:
> +          lib.mkIf (cfg.localAddress != null) {
> +            ${head (splitString "/" cfg.localAddress)} = [ "${name}.containers" ];
> +          }
> +        ) config.containers;

Looks right to me, do we have any tests for this functionality? I think I see we have a  few tests for the nixos-containers stuff.

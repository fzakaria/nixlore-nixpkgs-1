From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: deprecate networking.extraHosts
Date: Wed, 04 Jun 2025 15:28:29 +0000
Message-ID: <413925.rc2126889569@nixpkgs.nixlore.dev>
In-Reply-To: <413925.patch.817101993033@nixpkgs.nixlore.dev>
References: <413925@nixpkgs.nixlore.dev> <413925.patch.817101993033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413925#discussion_r2126889569
X-GitHub-Login: JohnRTitor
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

Please check if this is correct, I am kind of unsure.

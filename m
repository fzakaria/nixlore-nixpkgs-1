From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: check validity of config file
Date: Thu, 08 Feb 2024 20:11:10 +0000
Message-ID: <287299.rc1483539530@nixpkgs.nixlore.dev>
In-Reply-To: <287299.patch.80e79ded15d1@nixpkgs.nixlore.dev>
References: <287299@nixpkgs.nixlore.dev> <287299.patch.80e79ded15d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287299#discussion_r1483539530
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -24,12 +24,22 @@ let
> [...]
> +    cp ${confFileUnchecked} unbound.conf
> +    # fake stateDir which is not accesible in the sandbox
> +    mkdir -p $PWD/state
> +    sed -i unbound.conf \
> +      -e '/auto-trust-anchor-file/d' \
> +      -e "s|${cfg.stateDir}|$PWD/state|"
> +    ${cfg.package}/bin/unbound-checkconf unbound.conf
> +    touch $out

Isn't $out the final config being used by the actual daemon, and isn't $out empty here?

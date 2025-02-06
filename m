From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Thu, 06 Feb 2025 15:37:40 +0000
Message-ID: <366190.rc1944947571@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1940010745@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1940010745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1944947571
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -68,36 +69,38 @@ in
> [...]
>        checkPhase = optionalString cfg.checkConfig ''
> -        ln -s $out bird2.conf
> +        ln -s $out bird.conf
>          ${cfg.preCheckConfig}
> -        ${pkgs.buildPackages.bird}/bin/bird -d -p -c bird2.conf
> +        ${pkgs.buildPackages.bird}/bin/bird -d -p -c bird.conf
>        '';
>      };

Good point, changed that.

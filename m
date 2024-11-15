From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 15 Nov 2024 15:04:07 +0000
Message-ID: <287236.rc1843963626@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1843921124@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1843921124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1843963626
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,168 +1,549 @@
> [...]
> +            Unmanaged = true;
> +            ActivationPolicy = "manual";
> +          };
> +        }
> +      ));
> 
> -              documentation = [ "https://netbird.io/docs/" ];
> +      environment.etc = toClientAttrs (client: nameValuePair "netbird-${client.name}/config.d/50-nixos.json" {

I'm using those on some of my machines and while testing stuff.

From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 23:00:17 +0000
Message-ID: <348396.rc1800212148@nixpkgs.nixlore.dev>
In-Reply-To: <348396.rc1799758621@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.rc1799758621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1800212148
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -341,25 +341,66 @@ in {
>            '' }
>            chmod 640 ${runConfig}
>          '';
> -        serviceConfig = {
> +        serviceConfig = rec {

`IPAddressAllow` always takes precedence over `IPAddressDeny`, so overriding would be somewhat trivial. That said I'm very much not sure about how this would affect deployments

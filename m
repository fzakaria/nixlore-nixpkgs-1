From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frr: adapt to frr-9
Date: Wed, 29 May 2024 09:04:04 +0000
Message-ID: <274425.rc1618514655@nixpkgs.nixlore.dev>
In-Reply-To: <274425.rc1618438915@nixpkgs.nixlore.dev>
References: <274425@nixpkgs.nixlore.dev> <274425.rc1618438915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274425#discussion_r1618514655
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -137,6 +136,19 @@ in
>              '';
>            };
>          };
> +        mgmt = (serviceOptions "mgmt") // {
> +          enable = mkOption {
> +            type = types.bool;
> +            default = isEnabled "static";

Yeah, that would work.

> "this is when staticd is enabled" in description is not sufficient?

Expressions as the default don't render well on search.nixos.org iirc.

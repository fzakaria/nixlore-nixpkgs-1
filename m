From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use new variant of http2 option for angie package
Date: Fri, 05 Jan 2024 04:53:29 +0000
Message-ID: <277925.rc1442494325@nixpkgs.nixlore.dev>
In-Reply-To: <277925.rc1442320904@nixpkgs.nixlore.dev>
References: <277925@nixpkgs.nixlore.dev> <277925.rc1442320904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277925#discussion_r1442494325
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -472,7 +472,7 @@ let
>  
>    mkCertOwnershipAssertion = import ../../../security/acme/mk-cert-ownership-assertion.nix;
>  
> -  oldHTTP2 = versionOlder cfg.package.version "1.25.1";
> +  oldHTTP2 = (versionOlder cfg.package.version "1.25.1" && !(cfg.package.pname == "angie" || cfg.package.pname == "angieQuic"));

The suggested variant doesn't work.
I tested my variant with other packages - `openresty` and `tengine`.

From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make redirect status code configurable
Date: Sat, 02 Dec 2023 15:29:24 +0000
Message-ID: <271506.rc1412821956@nixpkgs.nixlore.dev>
In-Reply-To: <271506.rc1412592627@nixpkgs.nixlore.dev>
References: <271506@nixpkgs.nixlore.dev> <271506.rc1412592627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271506#discussion_r1412821956
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -307,8 +308,20 @@ with lib;
> [...]
> +        configurable with `redirectCode`) to the given hostname.
> +      '';
> +    };
> +
> +    redirectCode = mkOption {
> +      type = types.ints.between 300 399;
> +      default = 301;
> +      example = "308";

Thank you! Fixed

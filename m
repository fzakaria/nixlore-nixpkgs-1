From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 21 Jun 2025 19:51:32 +0000
Message-ID: <416148.rc2160134299@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2160131048@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2160131048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2160134299
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,567 @@
> [...]
> +        default = config.security.acme.defaults.email;
> +        defaultText = lib.literalExpression "config.security.acme.defaults.email";
> +        description = ''
> +          An email address for SSL certificate registration with Lets Encrypt. This should be an email you have access to.
> +        '';
> +      };
> +      # provide path to file to keep secrets out of the nix store
> +      pangolinEnvironmentFile = lib.mkOption {

gerbil has its own environment option, and want to keep the two distinct at first glance

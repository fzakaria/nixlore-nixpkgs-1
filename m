From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 21 Sep 2025 08:29:25 +0000
Message-ID: <416148.rc2366096903@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2160131048@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2160131048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2366096903
X-GitHub-Login: SigmaSquadron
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

Going back to this issue, please put the gerbil options under `service.gerbil`. Don't prefix options with the service name.

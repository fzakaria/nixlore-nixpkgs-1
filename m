From: "senseab" <senseab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Mon, 30 Dec 2024 08:58:02 +0000
Message-ID: <356098.rc1899388610@nixpkgs.nixlore.dev>
In-Reply-To: <356098.rc1899201023@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.rc1899201023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1899388610
X-GitHub-Login: senseab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +    behindProxy = mkOption {
> +      default = false;
> +      example = literalExpression ''
> +        true
> +      '';
> +      type = types.bool;
> +      description = "Behind the reverse proxy";

If there is an nginx instance as reverse proxy here, crproxy should use `--behind` option to work.

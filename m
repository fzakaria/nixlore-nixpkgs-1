From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Mon, 21 Oct 2024 19:05:33 +0000
Message-ID: <350302.rc1809357691@nixpkgs.nixlore.dev>
In-Reply-To: <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev> <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#discussion_r1809357691
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -212,6 +212,86 @@ with lib;
> [...]
> +          existing site you may want to ramp up the value gradually, or set it to
> +          0 to tell clients to drop their HSTS config for this domain.
> +        '';
> +      };
> +
> +      includeSubdomains = mkOption {
> +        type = types.bool;
> +        default = true;

I am not sure this should be on by default, it is a footgun unless you are really prepared. Lots of cases of random sub‐subdomains with internal test deployments or services that aren’t ready for it.

(Haven’t done a thorough review of the rest of the PR yet.)

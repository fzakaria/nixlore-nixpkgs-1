From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 07 Aug 2025 09:14:05 +0000
Message-ID: <416148.rc2259660704@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2258867748@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2258867748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2259660704
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,532 @@
> [...]
> +        assertion = (value == null) -> options.services.pangolin."${name}".type._optional or false;
> +        message = "services.pangolin.${name} must be provided when Pangolin is enabled.";
> +      }) cfg)
> +      ++ [
> +        {
> +          # wildcards implies (dnsProvider and traefikEnvironmentFile)
> +          assertion =
> +            finalSettings.domains.domain1.prefer_wildcard_cert

Hmm, this might be a problem. If creating/changing things, such as domains, in the UI modifies the `config.yml` (`finalSettings`), those changes will currently not be saved. Since `finalSettings` overwrites `config.yml` during build, `finalSettings.traefik` will never exist.

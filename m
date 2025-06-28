From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 28 Jun 2025 18:25:23 +0000
Message-ID: <416148.rc2173481637@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172162099@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172162099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173481637
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +        assertion = cfg.${opt} != null;
> +        message = "services.pangolin.${opt} must be provided when Pangolin is enabled.";
> +      }) (builtins.attrNames cfg)
> +      ++ [
> +        {
> +          # (wildcards => dnsProvider ^ traefikEnvironmentFile)
> +          assertion = finalSettings.domains.domain1.prefer_wildcard_cert -> cfg.dnsProvider != "";
> +          message = "services.pangolin. must be provided when Pangolin is enabled.";

hmm, indeed it does

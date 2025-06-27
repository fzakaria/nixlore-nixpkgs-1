From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 27 Jun 2025 14:24:11 +0000
Message-ID: <416148.rc2172162099@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2172162099
X-GitHub-Login: SigmaSquadron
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

This message seems wrong.

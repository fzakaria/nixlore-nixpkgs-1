From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 07 Aug 2025 10:09:29 +0000
Message-ID: <416148.rc2259802887@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2258867748@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2258867748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2259802887
X-GitHub-Login: SigmaSquadron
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

No, domains are stored in the db, not in the conf when adding them through the UI

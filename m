From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Wed, 26 Feb 2025 15:34:50 +0000
Message-ID: <385040.rc1971835081@nixpkgs.nixlore.dev>
In-Reply-To: <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r1971835081
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -678,7 +763,13 @@ in
> [...]
> -          socketOwner = if (cfg.nginx != null) then config.services.nginx.user else cfg.user;
> +          socketOwner =
> +            if (cfg.h2o != null) then
> +              config.services.h2o.user
> +            else if (cfg.nginx != null) then
> +              config.services.nginx.user
> +            else
> +              cfg.user;

This code makes me think we have a missing assertion that the user has not set both `cfg.h2o` and `cfg.nginx`.

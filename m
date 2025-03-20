From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 20 Mar 2025 16:52:45 +0000
Message-ID: <385040.rc2006073123@nixpkgs.nixlore.dev>
In-Reply-To: <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2006073123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -532,6 +593,9 @@ in
>              group = cfg.group;
>            };
>          }
> +        // lib.optionalAttrs (cfg.h2o != null) {
> +          "${config.services.h2o.user}".extraGroups = [ cfg.group ];
> +        }
>          // lib.optionalAttrs (cfg.nginx != null) {
>            "${config.services.nginx.user}".extraGroups = [ cfg.group ];

I think this will fail with a syntax error if nginx and h2o would be the same.

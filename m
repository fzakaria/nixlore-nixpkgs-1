From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/movim: fix minification options & document them
Date: Mon, 10 Mar 2025 04:46:17 +0000
Message-ID: <388600.rc1986596860@nixpkgs.nixlore.dev>
In-Reply-To: <388600.patch.5b820b674a92@nixpkgs.nixlore.dev>
References: <388600@nixpkgs.nixlore.dev> <388600.patch.5b820b674a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388600#discussion_r1986596860
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -50,22 +50,12 @@ let
> [...]
> -            lightningcss = lightningcss.package;
> -            scour = scour.package;
> -          }
> -        )
> -      );
> +      p = cfg.package.override ({
> +        inherit phpCfg;
> +        withPgsql = cfg.database.type == "pgsql";

Tangentially, #388428 would fix this issue

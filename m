From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 11.6.0+security-01 -> 12.0.0
Date: Thu, 08 May 2025 04:52:45 +0000
Message-ID: <404897.rc2078881322@nixpkgs.nixlore.dev>
In-Reply-To: <404897.rc2078587162@nixpkgs.nixlore.dev>
References: <404897@nixpkgs.nixlore.dev> <404897.rc2078587162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404897#discussion_r2078881322
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -164,4 +164,24 @@ buildGoModule rec {
> [...]
> +            let
> +              yarnSetupHook = lib.getName yarn-berry_4.yarnBerryConfigHook;
> +            in
> +            builtins.filter (x: lib.getName x != yarnSetupHook) nativeBuildInputs;
> +        }
> +      );
> +    }
> +  )

Ohh, I actually read through `buildGoModule`, but I totally missed this. That's a wayyy better solution than the shit I wrote. Will update later today, thanks!

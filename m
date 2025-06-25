From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Wed, 25 Jun 2025 08:08:31 +0000
Message-ID: <417985.rc2166079422@nixpkgs.nixlore.dev>
In-Reply-To: <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2166079422
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +        "application/octet-stream"
> +        "application/zip"
> +        "x-scheme-handler/foxglove"
> +      ];
> +    })
> +  ];
> +
> +  meta = {

Thinking about this again - `meta.hydraPlatforms = [ ]` should also be set.

This prevents the package from building on Hydra and binary-caching it - it's cheap to build after all, and caching can be problematic licensing-wise too.

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [Backport release-25.05] opencode: 0.0.46 -> 0.2.33
Date: Fri, 11 Jul 2025 09:45:16 +0000
Message-ID: <424150.rc2200247306@nixpkgs.nixlore.dev>
In-Reply-To: <424150.patch.16307406f28e@nixpkgs.nixlore.dev>
References: <424150@nixpkgs.nixlore.dev> <424150.patch.16307406f28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424150#discussion_r2200247306
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,40 +1,187 @@
> [...]
> +  models-dev-data = fetchurl {
> +    url = "https://models.dev/api.json";
> +    sha256 = "sha256-igxQOC+Hz2FnXIW/S4Px9WhRuBhcIQIHO+7U8jHU1TQ=";
> +  };
> +
> +  nativeBuildInputs = [ bun ];
> +
> +  patches = [ ./fix-models-macro.patch ];

A little comment explaining why this patch is needed would be nice.

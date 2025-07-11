From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [Backport release-25.05] opencode: 0.0.46 -> 0.2.33
Date: Fri, 11 Jul 2025 10:07:28 +0000
Message-ID: <424150.rc2200298249@nixpkgs.nixlore.dev>
In-Reply-To: <424150.rc2200246748@nixpkgs.nixlore.dev>
References: <424150@nixpkgs.nixlore.dev> <424150.rc2200246748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424150#discussion_r2200298249
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,40 +1,187 @@
> [...]
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +  };
> +
> +  models-dev-data = fetchurl {
> +    url = "https://models.dev/api.json";
> +    sha256 = "sha256-igxQOC+Hz2FnXIW/S4Px9WhRuBhcIQIHO+7U8jHU1TQ=";
> +  };

The file `packages/opencode/src/provider/models-macro.ts` fetches data from https://models.dev at build time. However, since web access is unavailable during the build, this patch prefetches the data and injects it via an environment variable. The hash is updated when running the `nix-update` script. Is there a better solution to that problem?

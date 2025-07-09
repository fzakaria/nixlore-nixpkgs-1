From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: fix cross-compilation issues
Date: Wed, 09 Jul 2025 08:47:26 +0000
Message-ID: <423545.rc2194437687@nixpkgs.nixlore.dev>
In-Reply-To: <423545.patch.f085ad6d3a74@nixpkgs.nixlore.dev>
References: <423545@nixpkgs.nixlore.dev> <423545.patch.f085ad6d3a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423545#discussion_r2194437687
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
> @@ -82,18 +84,29 @@ stdenv.mkDerivation rec {
> [...]
> +        --replace-fail install-apisoc-directory ""   \
> +        --replace-fail install-api-key ""
> +    ''
> +    + lib.optionalString (stdenv.system != buildPackages.stdenv.system) ''
> +      # ./configure call itself second time for build platform, if it fail -- it fails silently, make it visible
> +      # (this is not mandatory changing, but make further maintaining easier)
> +      substituteInPlace mk4build \
> +        --replace-fail "--quiet" ""

nit: I like having debug replaces like this only warn if they fail, that way the bot update won't get caught up on something that is only good for debugging, not affecting the actual build.
```suggestion
        --replace-warn "--quiet" ""
```

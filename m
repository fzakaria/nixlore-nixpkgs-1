From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Thu, 26 Dec 2024 17:36:42 +0000
Message-ID: <368048.rc1898035631@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2523369274@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2523369274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1898035631
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,258 @@
> [...]
> +  };
> +
> +  # Loop through all the packages and create a yarn cache for them
> +  yarnCaches = map (pkg: {
> +    inherit pkg;
> +    cache = fetchYarnDeps {
> +      src = lib.removeSuffix "/." (tabby.src + "/" + pkg);
> +      sha256 = builtins.getAttr pkg pkgHashes;

```suggestion
      hash = pkgHashes.${pkg};
```

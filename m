From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: support building with librsvg backend
Date: Sun, 17 Nov 2024 20:27:22 +0000
Message-ID: <356621.rc1845636864@nixpkgs.nixlore.dev>
In-Reply-To: <356621.patch.b5c19b4cb003@nixpkgs.nixlore.dev>
References: <356621@nixpkgs.nixlore.dev> <356621.patch.b5c19b4cb003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356621#discussion_r1845636864
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
> @@ -13,14 +13,16 @@
> [...]
> +  # Optional dependencies
>  , cairo
>  , libpng
> +, librsvg
>  }:
>  
> -assert svgSupport -> enableCairo;
> +assert (svgBackend == "nanosvg") -> enableCairo;

```suggestion
assert (svgSupport && svgBackend == "nanosvg") -> enableCairo;
```

This should be properly guarded, as if `svg-backend` is `"none"`, we don't actually need to enable Cairo

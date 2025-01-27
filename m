From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.amazonka: fix build
Date: Mon, 27 Jan 2025 14:18:17 +0000
Message-ID: <376564.rc1930603812@nixpkgs.nixlore.dev>
In-Reply-To: <376564.patch.a761d45ca2e1@nixpkgs.nixlore.dev>
References: <376564@nixpkgs.nixlore.dev> <376564.patch.a761d45ca2e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376564#discussion_r1930603812
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3114,3 +3114,33 @@ in
> [...]
> +    rev = "f3a7fca02fdbb832cc348e991983b1465225d50c";
> +    sha256 = "sha256-u+R+4WeCd16X8H2dkDHzD3nOLsvsTB0lLNUsbRT23aE=";
> +  };
> +  setAmazonkaSourceRoot =
> +    dir: drv:
> +    (overrideCabal (drv: { src = amazonkaSrc; }) drv).overrideAttrs (_oldAttrs: {
> +      sourceRoot = "${amazonkaSrc.name}/${dir}";
> +    });

Avoid `overrideAttrs` since changes won't persist over subsequent `overrideCabal` calls.

```suggestion
    (overrideCabal (drv: {
       src = amazonkaSrc;
       postUnpack = drv.postUnpack or "" + ''
         sourceRoot="$sourceRoot/${dir}"
       '';
     }) drv)
```

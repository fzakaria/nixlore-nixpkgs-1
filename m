From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veroroute: init at 2.39
Date: Wed, 01 Jan 2025 04:30:30 +0000
Message-ID: <369345.rc1900319691@nixpkgs.nixlore.dev>
In-Reply-To: <369345.patch.b448c6cf164c@nixpkgs.nixlore.dev>
References: <369345@nixpkgs.nixlore.dev> <369345.patch.b448c6cf164c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369345#discussion_r1900319691
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "veroroute";
> +  version = "2.39";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/veroroute/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

Download link should continue to work when pname is overridden

```suggestion
    url = "mirror://sourceforge/veroroute/veroroute-${finalAttrs.version}.tar.gz";
```

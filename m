From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] easyeffects: 7.1.6 -> 7.1.7; adopt; refactor
Date: Tue, 09 Jul 2024 09:42:53 +0000
Message-ID: <322534.rc1670148156@nixpkgs.nixlore.dev>
In-Reply-To: <322534.patch.008ab4c6f54d@nixpkgs.nixlore.dev>
References: <322534@nixpkgs.nixlore.dev> <322534.patch.008ab4c6f54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322534#discussion_r1670148156
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
> @@ -1,53 +1,59 @@
> [...]
> +  zita-convolver,
>  }:
> +let
> +  # Fix crashes with speexdsp effects
> +  speexdsp' = speexdsp.override { withFftw3 = false; };
> +in
>  
>  stdenv.mkDerivation rec {

Prefer using something like this instead of `rec`:

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

When you're already refactoring it

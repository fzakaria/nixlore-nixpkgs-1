From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick, graphicsmagick: remove build coreutils from cross-compiled output
Date: Wed, 28 Feb 2024 01:27:30 +0000
Message-ID: <291942.rc1505218520@nixpkgs.nixlore.dev>
In-Reply-To: <291942.patch.abc8ebc206f0@nixpkgs.nixlore.dev>
References: <291942@nixpkgs.nixlore.dev> <291942.patch.abc8ebc206f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291942#discussion_r1505218520
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
> @@ -64,6 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
>    enableParallelBuilding = true;
>  
>    configureFlags = [
> +    # specify delegates explicitly otherwise `convert` will invoke the build
> +    # coreutils for filetypes it doesn't natively support.
> +    "MVDelegate=${coreutils}/bin/mv"

```suggestion
    "MVDelegate=${let.getExe' coreutils "mv"}"
```

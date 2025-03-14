From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 2 symlink 2 hack
Date: Fri, 14 Mar 2025 09:54:41 +0000
Message-ID: <380325.c2724199001@nixpkgs.nixlore.dev>
In-Reply-To: <380325@nixpkgs.nixlore.dev>
References: <380325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380325#issuecomment-2724199001
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On current nixpkgs master we would work around this by
> 
> ```diff
> --- a/pkgs/by-name/cl/claws-mail/package.nix
> +++ b/pkgs/by-name/cl/claws-mail/package.nix
> @@ -331,6 +331,12 @@ stdenv.mkDerivation rec {
>        feature: map (flag: lib.strings.enableFeature feature.enabled flag) feature.flags
>      ) features);
>  
> +  # FIXME: ugly hack for https://github.com/NixOS/nixpkgs/pull/389009
> +  postConfigure = ''
> +    substituteInPlace libtool \
> +      --replace 'for search_ext in .la $std_shrext .so .a' 'for search_ext in $std_shrext .so .a'
> +  '';
> +
>    enableParallelBuilding = true;
>  
>    preFixup = ''
> ```
> 
> I didn't push this one, as the package won't build anyway, for a different reason.

Along with `enablePluginClamd = false;` I was able to get my system to build against `master`. Thank you!

From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftricks: init at 0.4.1
Date: Sun, 02 Feb 2025 20:02:51 +0000
Message-ID: <378896.c2629534493@nixpkgs.nixlore.dev>
In-Reply-To: <378896@nixpkgs.nixlore.dev>
References: <378896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378896#issuecomment-2629534493
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The solution I posted leads to wrapping the binary multiple times:
> 
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-378896/nixpkgs]$ ls -lah result/bin/
> total 168K
> dr-xr-xr-x 1 root root  362 Jan  1  1970 .
> dr-xr-xr-x 1 root root   16 Jan  1  1970 ..
> -r-xr-xr-x 2 root root  16K Jan  1  1970 com.github.muriloventuroso.pdftricks
> -r-xr-xr-x 2 root root  16K Jan  1  1970 .com.github.muriloventuroso.pdftricks-wrapped
> -r-xr-xr-x 2 root root  16K Jan  1  1970 .com.github.muriloventuroso.pdftricks-wrapped_
> -r-xr-xr-x 2 root root 118K Jan  1  1970 ..com.github.muriloventuroso.pdftricks-wrapped-wrapped
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-378896/nixpkgs]$
> ```
> 
> These solutions work for: (but I have not figured out what the prefered way to deal with this is)
> 
> ```diff
> diff --git a/pkgs/by-name/pd/pdftricks/package.nix b/pkgs/by-name/pd/pdftricks/package.nix
> index b9db630a52c7..516eb09c8414 100644
> --- a/pkgs/by-name/pd/pdftricks/package.nix
> +++ b/pkgs/by-name/pd/pdftricks/package.nix
> @@ -42,9 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ghostscript
>    ];
>  
> -  postInstall = ''
> -    wrapProgram $out/bin/com.github.muriloventuroso.pdftricks \
> +  preFixup = ''
> +    gappsWrapperArgs+=(
>        --prefix PATH : ${lib.makeBinPath [ ghostscript ]}
> +    )
>    '';
>  
>    meta = {
> ```
> 
> ```diff
> diff --git a/pkgs/by-name/pd/pdftricks/package.nix b/pkgs/by-name/pd/pdftricks/package.nix
> index b9db630a52c7..9859791b057b 100644
> --- a/pkgs/by-name/pd/pdftricks/package.nix
> +++ b/pkgs/by-name/pd/pdftricks/package.nix
> @@ -10,6 +10,7 @@
>    pantheon,
>    ninja,
>    ghostscript,
> +  makeWrapper,
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "pdftricks";
> @@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
>      vala
>      wrapGAppsHook3
>      ninja
> +    makeWrapper
>    ];
>  
>    postPatch = ''
> @@ -42,9 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
>      ghostscript
>    ];
>  
> -  postInstall = ''
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
>      wrapProgram $out/bin/com.github.muriloventuroso.pdftricks \
> -      --prefix PATH : ${lib.makeBinPath [ ghostscript ]}
> +      --prefix PATH : ${lib.makeBinPath [ ghostscript ]} \
> +      ''${gappsWrapperArgs[@]}
>    '';
>  
>    meta = {
> ```

I wrote the second one, I saw a lot of other packages using this method, I think it is the most explicit.

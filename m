From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoarder: don't set phases, don't overwrite fixupPhase, minor cleanups
Date: Sat, 19 Apr 2025 14:46:31 +0000
Message-ID: <397826.c2816736079@nixpkgs.nixlore.dev>
In-Reply-To: <397826@nixpkgs.nixlore.dev>
References: <397826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397826#issuecomment-2816736079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `pnpm --prod clean`, build time is down to 11 min (~4 min fixup phase) and 125k files totaling 1.5G.
>
> Full diff
>
> ```diff
> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> index bd8dd0a2862d..9b17e45bfcf0 100644
> --- a/pkgs/by-name/ho/hoarder/package.nix
> +++ b/pkgs/by-name/ho/hoarder/package.nix
> @@ -78,6 +78,15 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postBuild
>    '';
>  
> +  preInstall = ''
> +    # remove dep dependencies
> +    pnpm --ignore-scripts --prod prune
> +
> +    # Remove large dependencies that are not necessary during runtime
> +    rm -rf node_modules/{@next,next,@swc,react-native,monaco-editor,faker,@typescript-eslint,@microsoft,@typescript-eslint,pdfjs-dist,@hoarder/prettier-config}
> +
> +    # Remove broken symlinks
> +    find . -type l ! -exec test -e {} \; -delete
> +  '';
> +
>    installPhase = ''
>      runHook preInstall
>  
> @@ -117,14 +126,6 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  postFixup = ''
> -    # Remove large dependencies that are not necessary during runtime
> -    rm -rf $out/lib/hoarder/node_modules/{@next,next,@swc,react-native,monaco-editor,faker,@typescript-eslint,@microsoft,@typescript-eslint,pdfjs-dist}
> -
> -    # Remove broken symlinks
> -    find $out -type l ! -exec test -e {} \; -delete
> -  '';
> -
>    meta = {
>      homepage = "https://github.com/hoarder-app/hoarder";
>      description = "Self-hostable bookmark-everything app with a touch of AI for the data hoarders out there";
> ```
>
>
> This can be still improved, should I send a PR to this repo, or to your fork, or you prefer patches in comments?
>
> Also removing .map and .ts files improves it a lot: 8m24s build time (3m38s fixupPhase), 89k files totaling 1.2G
>
> Full diff
>
> ```diff
> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> index bd8dd0a2862d..9a748f800f7c 100644
> --- a/pkgs/by-name/ho/hoarder/package.nix
> +++ b/pkgs/by-name/ho/hoarder/package.nix
> @@ -78,6 +78,20 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postBuild
>    '';
>  
> +  preInstall = ''
> +    # Remove dep dependencies
> +    pnpm --ignore-scripts --prod prune
> +
> +    # Remove large dependencies that are not necessary during runtime
> +    rm -rf node_modules/{@next,next,@swc,react-native,monaco-editor,faker,@typescript-eslint,@microsoft,@typescript-eslint,pdfjs-dist,@hoarder/prettier-config}
> +
> +    # Remove file types not needed for production
> +    find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
> +
> +    # Remove broken symlinks
> +    find . -type l ! -exec test -e {} \; -delete
> +  '';
> +
>    installPhase = ''
>      runHook preInstall
>  
> @@ -117,14 +131,6 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  postFixup = ''
> -    # Remove large dependencies that are not necessary during runtime
> -    rm -rf $out/lib/hoarder/node_modules/{@next,next,@swc,react-native,monaco-editor,faker,@typescript-eslint,@microsoft,@typescript-eslint,pdfjs-dist}
> -
> -    # Remove broken symlinks
> -    find $out -type l ! -exec test -e {} \; -delete
> -  '';
> -
>    meta = {
>      homepage = "https://github.com/hoarder-app/hoarder";
>      description = "Self-hostable bookmark-everything app with a touch of AI for the data hoarders out there";
> ```
>

Please create a PR against nixpkgs.

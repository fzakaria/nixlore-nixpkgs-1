From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: init at 2.0.0-unstable-2024-12-25
Date: Wed, 01 Jan 2025 12:30:30 +0000
Message-ID: <301666.c2566989147@nixpkgs.nixlore.dev>
In-Reply-To: <301666@nixpkgs.nixlore.dev>
References: <301666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301666#issuecomment-2566989147
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To make the package ready for strictDeps: #178468
> 
> ```diff
> diff --git a/pkgs/by-name/me/mesen/package.nix b/pkgs/by-name/me/mesen/package.nix
> index a714e5e6deea..479a9aed032d 100644
> --- a/pkgs/by-name/me/mesen/package.nix
> +++ b/pkgs/by-name/me/mesen/package.nix
> @@ -28,6 +28,11 @@ buildDotnetModule rec {
>      ./dont-zip-libraries.patch
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace makefile \
> +      --replace-fail 'sdl2-config' '${lib.getExe' (lib.getDev SDL2) "sdl2-config"}'
> +  '';
> +
>    dotnet-sdk = dotnetCorePackages.sdk_8_0;
>    dotnet-runtime = dotnetCorePackages.runtime_8_0;
>  
> @@ -52,7 +57,7 @@ buildDotnetModule rec {
>    # according to upstream, compiling with clang creates a faster binary
>    passthru.core = clangStdenv.mkDerivation {
>      pname = "mesen-core";
> -    inherit version src;
> +    inherit version src patches postPatch;
>  
>      enableParallelBuilding = true;
> ```
> 
> You can add `strictDeps = true` in the core derivation if you want.

Is it not enough to just add `SDL2` to `nativeBuildInputs` too?

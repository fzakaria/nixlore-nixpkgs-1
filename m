From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Sun, 17 Aug 2025 06:07:56 +0000
Message-ID: <420035.c3194158494@nixpkgs.nixlore.dev>
In-Reply-To: <420035@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#issuecomment-3194158494
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a method of dealing with protogen that you might prefer:
> 
> ```diff
> diff --git a/pkgs/by-name/pi/pixieditor/deps.json b/pkgs/by-name/pi/pixieditor/deps.json
> index 0986db8a2502..befb5d131894 100644
> --- a/pkgs/by-name/pi/pixieditor/deps.json
> +++ b/pkgs/by-name/pi/pixieditor/deps.json
> @@ -499,6 +499,11 @@
>      "version": "3.2.52",
>      "hash": "sha256-/9Jj26tuSKeYJb9udwew5i5EVvaoeNu/vBCKS0VhSQQ="
>    },
> +  {
> +    "pname": "protobuf-net.Protogen",
> +    "version": "3.2.52",
> +    "hash": "sha256-sKVCXtd5qD86D2FOgjMXh37P6IrcmqmaoJregAhLFGY="
> +  },
>    {
>      "pname": "Qoi.NetStandard",
>      "version": "1.0.0",
> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> index 92d3c79b4a7d..bb9a4cf319be 100644
> --- a/pkgs/by-name/pi/pixieditor/package.nix
> +++ b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -21,12 +21,6 @@
>    librsvg,
>  }:
>  let
> -  protogen = buildDotnetGlobalTool {
> -    pname = "protogen";
> -    nugetName = "protobuf-net.Protogen";
> -    version = "3.2.42";
> -    nugetSha256 = "sha256-ADAkEfgzA7Po/pkV6wp7f7oyB8yvnJfOs7UriUDTgdc=";
> -  };
>    # wasi-sdk-bin = fetchzip {
>    #   url = "https://github.com/WebAssembly/wasi-sdk/releases/download/wasi-sdk-25/wasi-sdk-25.0-x86_64-linux.tar.gz";
>    #   hash = "sha256-tKuGRXljb6mDZjG20NsmrL01A04uCWOCYn1njfLw53Y=";
> @@ -45,7 +39,6 @@ buildDotnetModule (finalAttrs: {
>    };
>  
>    patches = [
> -    ./patches/0000-fix-protogen.patch
>      ./patches/0001-fix-nix-bin-path.patch
>      ./patches/0002-set-build-id.patch
>      (replaceVars ./patches/0003-use-sys-ffmpeg.patch {
> @@ -59,7 +52,6 @@ buildDotnetModule (finalAttrs: {
>    '';
>  
>    nativeBuildInputs = [
> -    protogen
>      librsvg
>      copyDesktopItems
>    ];
> @@ -67,6 +59,12 @@ buildDotnetModule (finalAttrs: {
>    dotnet-sdk = dotnetCorePackages.sdk_8_0;
>    dotnet-runtime = dotnetCorePackages.runtime_8_0;
>  
> +  postConfigure = ''
> +    dotnet build -t:InstallProtogen src/PixiEditor.Extensions.CommonApi/PixiEditor.Extensions.CommonApi.csproj
> +  '';
> +
> +  linkNugetPackages = true;
> +
>    nugetDeps = ./deps.json;
>  
>    buildType = "ReleaseNoUpdate";
> ```
> 
> This works because `fetch-deps` only runs up to `configurePhase` by default. `linkNugetPackages` is required because tools don't really support `NUGET_FALLBACK_PACKAGES`.

ohh i was not aware of that. im going to go through the suggestions one i have some free time

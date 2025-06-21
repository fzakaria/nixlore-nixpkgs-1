From: "afix-space" <afix-space@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jugglinglab: add jlab CLI tool, add flag to install example patterns
Date: Sat, 21 Jun 2025 17:22:37 +0000
Message-ID: <418704.rc2160091905@nixpkgs.nixlore.dev>
In-Reply-To: <418704.rc2160045620@nixpkgs.nixlore.dev>
References: <418704@nixpkgs.nixlore.dev> <418704.rc2160045620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418704#discussion_r2160091905
X-GitHub-Login: afix-space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jugglinglab/package.nix b/pkgs/by-name/ju/jugglinglab/package.nix
> @@ -46,13 +58,25 @@ maven.buildMavenPackage rec {
> [...]
>  
>      install -Dm644 bin/JugglingLab.jar -t $out/share/jugglinglab
>      ${lib.optionalString (platformName != null) ''
>        install -Dm755 bin/ortools-lib/ortools-${platformName}/* -t $out/lib/ortools-lib
>      ''}
> +    ${lib.optionalString withPatterns ''
> +      cp -a $patterns $out/share/jugglinglab/patterns;
> +    ''}

sure :-)

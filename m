From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 24.07 -> 25.01
Date: Fri, 03 Jan 2025 21:12:39 +0000
Message-ID: <370713.rc1902171139@nixpkgs.nixlore.dev>
In-Reply-To: <370713.rc1902169004@nixpkgs.nixlore.dev>
References: <370713@nixpkgs.nixlore.dev> <370713.rc1902169004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370713#discussion_r1902171139
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -39,12 +41,28 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  meta = with lib; {
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  # `hx --version` outputs 25.1 instead of 25.01
> +  preVersionCheck = ''
> +    export version=${lib.replaceStrings [ "0" ] [ "" ] version}

This is very true... I can't think of another solution for now... Why can't they use a consistent version scheme X) ?

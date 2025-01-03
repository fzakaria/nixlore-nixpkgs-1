From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: 0.21-unstable-2021-09-01 -> 0.22
Date: Fri, 03 Jan 2025 12:01:22 +0000
Message-ID: <368294.rc1901721362@nixpkgs.nixlore.dev>
In-Reply-To: <368294.rc1901720435@nixpkgs.nixlore.dev>
References: <368294@nixpkgs.nixlore.dev> <368294.rc1901720435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368294#discussion_r1901721362
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -60,12 +56,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    doInstallCheck = true;
>  
> -  nativeInstallCheckInputs = [ kyua ];
> +  nativeInstallCheckInputs = [
> +    kyua
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];

Oh right, how have I missed that X)

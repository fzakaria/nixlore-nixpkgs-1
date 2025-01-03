From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 24.07 -> 25.01
Date: Fri, 03 Jan 2025 21:14:28 +0000
Message-ID: <370713.rc1902172080@nixpkgs.nixlore.dev>
In-Reply-To: <370713.rc1902169004@nixpkgs.nixlore.dev>
References: <370713@nixpkgs.nixlore.dev> <370713.rc1902169004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370713#discussion_r1902172080
X-GitHub-Login: Defelo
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

I think something like `lib.replaceStrings [ ".0" ] [ "." ] version` would work, but also can't think of something less ugly...

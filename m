From: "gcleroux" <gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Wed, 29 May 2024 17:45:57 +0000
Message-ID: <295447.rc1619265996@nixpkgs.nixlore.dev>
In-Reply-To: <295447.rc1615264287@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.rc1615264287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1619265996
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -35,14 +38,18 @@ appimageTools.wrapAppImage rec {
>    # to allow non-root modifications to the keyboards.
>  
>    extraInstallCommands = ''
> -    install -m 444 -D ${src}/Bazecor.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/Bazecor.desktop \
> -      --replace 'Exec=Bazecor' 'Exec=bazecor'
> +    source "${makeWrapper}/nix-support/setup-hook"

I could be wrong, but iirc I don't think there's a nativeBuildInputs with appimageTools. 

If it's not available, we would need to rework the PR completely to use `mkDerivation` instead and it would make more sense to use apimageTools imo.

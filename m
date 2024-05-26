From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Sun, 26 May 2024 16:52:49 +0000
Message-ID: <295447.rc1615264287@nixpkgs.nixlore.dev>
In-Reply-To: <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1615264287
X-GitHub-Login: SuperSandro2000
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

Can't we add makeWrapper to nativeBuildInputs?

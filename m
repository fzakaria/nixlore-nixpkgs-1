From: "gcleroux" <gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Tue, 14 May 2024 01:21:52 +0000
Message-ID: <295447.rc1599264232@nixpkgs.nixlore.dev>
In-Reply-To: <295447.rc1597689205@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.rc1597689205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1599264232
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -17,34 +13,40 @@ appimageTools.wrapAppImage rec {
> [...]
>    #   services.udev.packages = [ pkgs.bazecor ];
>    # to allow non-root modifications to the keyboards.
>  
>    extraInstallCommands = ''
> -    install -m 444 -D ${src}/Bazecor.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/Bazecor.desktop \
> -      --replace 'Exec=Bazecor' 'Exec=bazecor'
> +    ln -s $out/bin/${pname}-${version} $out/bin/${pname}

@gvolpe I think this PR has been gathering dust for too long and resulted in this breakage. 

`appimageTools` no longer creates a binary `$out/bin/${name}` if `pname` and `version` are provided. See #271071.

It used to be needed at the time I wrote this PR. Fixed with this commit https://github.com/NixOS/nixpkgs/commit/94b12e2654f08f0fedd53ad506a6c1641a63733e.

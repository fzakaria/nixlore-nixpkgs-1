From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jan: enable ozone wayland support
Date: Fri, 19 Apr 2024 06:25:04 +0000
Message-ID: <305239.rc1571881338@nixpkgs.nixlore.dev>
In-Reply-To: <305239.r2010618268@nixpkgs.nixlore.dev>
References: <305239@nixpkgs.nixlore.dev> <305239.r2010618268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305239#discussion_r1571881338
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
> @@ -17,9 +14,12 @@ appimageTools.wrapType2 {
>    inherit pname version src;
>  
>    extraInstallCommands = ''
> -    mv $out/bin/jan-${version} $out/bin/jan
> -    install -Dm444 ${appimageContents}/jan.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/jan.desktop \
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}

Don't re-use `pname`. It creates a binding that goes too far. Imagine if `pname` gets updated, the whole derivation is broken.

From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 16 Aug 2024 13:38:14 +0000
Message-ID: <328980.rc1719857247@nixpkgs.nixlore.dev>
In-Reply-To: <328980.rc1719846992@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.rc1719846992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1719857247
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1803,10 +1803,23 @@ let
>        '';
>      });
>  
> -    torch = old.torch.overrideAttrs (attrs: {
> -      preConfigure = ''
> -        patchShebangs configure
> -      '';

The original R torch package was indeed source built but didn't provide the torch library, it suggested users to download and install it on first run

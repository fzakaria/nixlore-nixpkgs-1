From: "RZI3D" <RZI3D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betaflight Configurator won't launch.
Date: Thu, 23 Apr 2026 16:47:02 +0000
Message-ID: <305779.c4306197885@nixpkgs.nixlore.dev>
In-Reply-To: <305779@nixpkgs.nixlore.dev>
References: <305779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305779#issuecomment-4306197885
X-GitHub-Login: RZI3D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting this issue up to now, had to run it using the overlay and `betaflight-configurator --enable-chrome-browser-cloud-management`

> > > Downgrading nwjs to 0.84.0 fixes this. Upstream bundles 0.72.0 so they likely haven't seen this yet.
> > 
> > 
> > How do you downgrade this?
> 
> You can use an overlay, something like this (not using the sdk):
> 
> ```
> nixpkgs = {
>     overlays = [
>       (final: prev: {
>         nwjs = prev.nwjs.overrideAttrs {
>           version = "0.84.0";
>           src = prev.fetchurl {
>             url = "https://dl.nwjs.io/v0.84.0/nwjs-v0.84.0-linux-x64.tar.gz";
>             hash = "sha256-VIygMzCPTKzLr47bG1DYy/zj0OxsjGcms0G1BkI/TEI=";
>           };
>         };
>       })
>     ];
>   };
> ```

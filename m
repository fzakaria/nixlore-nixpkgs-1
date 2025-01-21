From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eb-garamond: add TTF and WOFF
Date: Tue, 21 Jan 2025 10:15:17 +0000
Message-ID: <375307.rc1923439929@nixpkgs.nixlore.dev>
In-Reply-To: <375307.rc1922784542@nixpkgs.nixlore.dev>
References: <375307@nixpkgs.nixlore.dev> <375307.rc1922784542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375307#discussion_r1923439929
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
> @@ -1,23 +1,40 @@
> [...]
>  
> -    install -Dm644 otf/*.otf                                 -t $out/share/fonts/opentype
> -    install -Dm644 Changes README.markdown README.xelualatex -t $out/share/doc/${pname}-${version}
> +    install -Dm644 build/*.ttf  -t $out/share/fonts/truetype
> +    install -Dm644 build/*.otf  -t $out/share/fonts/opentype
> +    install -Dm644 web/*.woff   -t $out/share/fonts/woff
> +
> +    install -Dm644 Changes README.md README.xelualatex -t $out/share/doc/${pname}-${version}

We had a [discussion](https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$tujMgTVVOr78B3t1CNNLQjCzjN0jf879USg3EZVhB8A?via=nixos.org&via=matrix.org&via=tchncs.de) about this in the [Nixpkgs / NixOS contributions](https://matrix.to/#/%23dev:nixos.org) room on Matrix yesterday. Here is the excerpt:

> Niklas Korz: Is there a general preference for font packages to only provide truetype instead of opentype?
>
> Niklas Korz: the majority I've seen only provides ttf, some provide otf, and some both
>
> rnhmjoj: I would say no, why? opentype is the newer standard with more features
>
> Niklas Korz: just trying to figure out if this was an accidental pattern that got established by copy pasta or if it's worth looking into adding opentype where possible :) I take your response as a "yes, add it" 😄
>
> Niklas Korz: https://stackoverflow.com/a/27197238
> > both formats are simply different kinds of OpenType (the spec) fonts
> >
> > files ending in .otf are almost universally OpenType fonts with the glyphs encoded using a CFF block, and .ttf files are almost universally OpenType fonts with the glyphs encoded using the TrueType glyf/loca set
> >
> > CFF fonts are generally smaller because their graphics instructions are incredibly rich (cubic curves, highly controllable rasterizer hints, arbitrary byte subroutines for reusing any shared outline or outline property), but that also means they take more time to decode
>
> Niklas Korz: that does sound like otf would be preferred nowadays
>
> Perchun Pak: Perhaps there could be `pkgs.fontToOTF` function 
>
> rnhmjoj: yes, and unless the files have been generated in some different way, I'd provide only opentype. both is just a waste of space
>
> Niklas Korz: I think conversion of fonts would be worse than just shipping ttf
>
> Niklas Korz: but in the case of fonts built from source, otf would be superior
>
> Niklas Korz: to quote that stackoverflow answer:
> > For this it also matters whether you have a "real" .otf file (i.e. OpenType with CFF outline data) or not: a properly designed, real .otf file is going to be much smaller than an equivalent .ttf file, but if you got that .otf file through something like Font Squirrel as part of a font formats bundle that started life as a .ttf, that won't be the case and you might as well use the original .ttf instead
>
> Perchun Pak: Oh okay

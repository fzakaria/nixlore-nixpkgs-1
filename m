From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onyx: init at 20240928
Date: Mon, 10 Feb 2025 07:49:25 +0000
Message-ID: <376871.rc1948537535@nixpkgs.nixlore.dev>
In-Reply-To: <376871.patch.50c446cf2dfd@nixpkgs.nixlore.dev>
References: <376871@nixpkgs.nixlore.dev> <376871.patch.50c446cf2dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376871#discussion_r1948537535
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Convert songs between Clone Hero, Rock Band, and Guitar Hero";
> +    homepage = "https://github.com/mtolly/onyx";
> +    license = licenses.gpl3Only;

The README says:

> The Onyx software is free software via the [GNU GPL v3](https://www.gnu.org/licenses/gpl.html).
>
>My transcriptions (not the compositions) are freely licensed under [Creative Commons Attribution-ShareAlike](http://creativecommons.org/licenses/by-sa/4.0/). All compositions are the property of the original artists.
>
> In addition to my own charts, this repository contains work by several other authors, including: Harmonix, [Grinnz](https://www.youtube.com/user/SHGrinnz), [mazegeek999](http://pksage.com/ccc/IPS/index.php?/topic/13775-mazegeeks-customs-1117-tarkus-by-emerson-lake-palmer/), [TheLieInKing](http://www.fretsonfire.net/forums/viewtopic.php?f=5&t=45301), and more. (Credited in individual song READMEs.) Other authors' work hosted here is not necessarily licensed in the same way; please contact them if you want permission to redistribute or repackage charts.

Just do double check: We only distribute the software and none of the other stuff mentioned here?

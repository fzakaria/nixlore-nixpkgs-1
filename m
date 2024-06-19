From: "mynery" <mynery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Wed, 19 Jun 2024 18:09:06 +0000
Message-ID: <304751.c2179264033@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2179264033
X-GitHub-Login: mynery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> p.s. something like this would work:
> 
> ```
> { squashfsTools, fetchurl, lib, stdenv }:
> 
> stdenv.mkDerivation rec {
>   pname = "chromium-codecs-ffmpeg-extra";
>   version = "124.0.6367.60";
> 
>   filename = if stdenv.isx86_64 then "XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_2828.snap" else "XKEcBqPM06H1Z7zGOdG5fbICuf8NWK5R_2822.snap";
>   src = fetchurl {
>     url = "https://api.snapcraft.io/api/v1/snaps/download/${filename}";
>     hash = if stdenv.isx86_64 then "sha256-7kSqb5MYZoTDzqkwP/47fkCtULGUeZvUis+SKQB39Q4=" else "sha256-DyguGWdzVTwRaCI7pfya2iHkftkCrUgrtakie6jakXs=";
>   };
> 
>   buildInputs = [ squashfsTools ];
> 
>   unpackPhase = ''
>     unsquashfs -dest . $src
>   '';
> 
>   installPhase = ''
>     install -vD usr/lib/chromium-browser/libffmpeg.so $out/lib/libffmpeg.so
>   '';
> 
>   meta = with lib; {
>     description = "Additional support for proprietary codecs for Vivaldi";
>     homepage    = "https://ffmpeg.org/";
>     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>     license     = licenses.lgpl21;
>     maintainers = with maintainers; [ betaboon cawilliamson fptje ];
>     platforms   = [ "x86_64-linux" "aarch64-linux" ];
>   };
> }
> ```

Just wanted to say that this worked perfectly for me, _but_ I also had to modify the vivaldi package itself.
There is opt/${vivaldiName}/lib/libffmpeg.so present in vivaldi as is and if I remove that and replace it to a symlink to the result of the above, I can use everything I expect.

Is this something the package needs to be adjusted for? I am not that deep into how upstream works. I think at the least there could be an option to make such a symlink.

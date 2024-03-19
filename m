From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice{-cn}: fix bold font rendering glitch
Date: Tue, 19 Mar 2024 06:48:47 +0000
Message-ID: <291466.rc1529818411@nixpkgs.nixlore.dev>
In-Reply-To: <291466.rc1528374151@nixpkgs.nixlore.dev>
References: <291466@nixpkgs.nixlore.dev> <291466.rc1528374151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291466#discussion_r1529818411
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -114,6 +115,14 @@ stdenv.mkDerivation rec {
>        substituteInPlace $i \
>          --replace /usr/bin $out/bin
>      done
> +
> +    rm -f $out/opt/kingsoft/wps-office/office6/libfreetype.so.6
> +    ln -sf ${freetype.overrideAttrs (e: rec {
> +      patches = e.patches ++ [
> +        ./0000-WPS-compatiblity.patch

If a patch to FreeType only affects WPS software, the patch is acceptable, 

e.g. by keeping the FreeType variant only in the WPS directory. 

There are also patches in ArchLinux, check out this https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=freetype2-wps

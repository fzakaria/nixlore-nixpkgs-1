From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lilypond: modernise, enable docs
Date: Wed, 30 Apr 2025 22:29:26 +0000
Message-ID: <393173.rc2069563604@nixpkgs.nixlore.dev>
In-Reply-To: <393173.patch.7b6b40975526@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev> <393173.patch.7b6b40975526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173#discussion_r2069563604
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -69,47 +70,54 @@ stdenv.mkDerivation rec {
>    '';
>  
>    configureFlags = [
> -    "--disable-documentation"
>      # FIXME: these URW fonts are not OTF, configure reports "URW++ OTF files... no".
>      "--with-urwotf-dir=${ghostscript.fonts}/share/fonts"
>      "--with-texgyre-dir=${gyre-fonts}/share/fonts/truetype/"

There's a warning that these flags are unrecognized so they can be probably removed.
```
configure: WARNING: unrecognized options: --disable-static, --with-urwotf-dir, --with-texgyre-dir
```

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wipe: fix cross-compilation
Date: Wed, 15 Jan 2025 17:55:46 +0000
Message-ID: <373438.rc1917112947@nixpkgs.nixlore.dev>
In-Reply-To: <373438.patch.16238201caa1@nixpkgs.nixlore.dev>
References: <373438@nixpkgs.nixlore.dev> <373438.patch.16238201caa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373438#discussion_r1917112947
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wipe/package.nix b/pkgs/by-name/wi/wipe/package.nix
> @@ -11,9 +11,14 @@ stdenv.mkDerivation rec {
> [...]
>      url = "mirror://sourceforge/wipe/${version}/${pname}-${version}.tar.bz2";
> -    sha256 = "180snqvh6k6il6prb19fncflf2jcvkihlb4w84sbndcv1wvicfa6";
> +    hash = "sha256-RjkWNw+bNbs0QZwsCuPcTApHHbMuhZWvodFMAze2GqA=";
>    };
>  
> +  postPatch = ''
> +    # Do not strip binary during install
> +    sed -i 's/\$(INSTALL_BIN) -s/\$(INSTALL_BIN)/' Makefile.in

```suggestion
    substituteInPlace Makefile.in \
      --replace-fail '$(INSTALL_BIN) -s' '$(INSTALL_BIN)'
```

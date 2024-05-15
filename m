From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 08:06:40 +0000
Message-ID: <311780.rc1601155331@nixpkgs.nixlore.dev>
In-Reply-To: <311780.rc1601141979@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.rc1601141979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601155331
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/base.nix b/pkgs/applications/emulators/cdemu/base.nix
> @@ -1,12 +1,16 @@
> [...]
>    src = fetchurl {
>      url = "mirror://sourceforge/cdemu/${pname}-${version}.tar.xz";
> -    sha256 = pkgSha256;
> +    inherit sha256;
>    };
> -  nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [ pkg-config cmake ];
> +  nativeBuildInputs = nativeBuildInputs ++ [ pkg-config cmake ];
>    setSourceRoot = ''

I think cdemu might even predate the cmake build hook. In any case, it was my very first PR in this repo, so please forgive the clumsy style. I'll try your suggestion.

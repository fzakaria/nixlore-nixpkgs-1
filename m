From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 07:56:30 +0000
Message-ID: <311780.rc1601141979@nixpkgs.nixlore.dev>
In-Reply-To: <311780.patch.8a01a18b1ceb@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.patch.8a01a18b1ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601141979
X-GitHub-Login: jtojnar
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

Why is `setSourceRoot` even needed? Also why not use `cmakeDir` and `cmakeFlags` and rely on the default `cmakeConfigurePhase`?

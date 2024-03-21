From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Thu, 21 Mar 2024 12:09:45 +0000
Message-ID: <288072.rc1533779330@nixpkgs.nixlore.dev>
In-Reply-To: <288072.rc1486462166@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.rc1486462166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1533779330
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -48,14 +49,26 @@ stdenv.mkDerivation rec {
> [...]
> +  });
> +
> +  postInstall = ''
> +    if [ ! -z "$roms" ]; then
> +      mkdir -p $out/share/86Box
> +      ln -s $roms $out/share/86Box/roms
> +    fi
> +  '' + (lib.optionalString stdenv.isLinux ''

Fixed

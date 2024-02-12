From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Mon, 12 Feb 2024 16:34:53 +0000
Message-ID: <288072.rc1486462166@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1486462166
X-GitHub-Login: SuperSandro2000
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

The ( is superfluous here

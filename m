From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Mon, 16 Dec 2024 23:48:45 +0000
Message-ID: <364975.rc1887717585@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1887717585
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v1.0.0";
> +    hash = "sha256-0ahM9eZInPNSA6K463Ul4ot2PPplBNI2ypBRwfG6Lpo=";
> +  };
> +  buildInputs = [ zig ];
> +  buildPhase = ''
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      # On Darwin the executable needs to link to libSystem found in /usr/lib/
> +      export LIBRARY_PATH=/usr/lib

AFAICT The Nix sandbox doesn't provide access to system paths like /usr/lib during compilation, so I'm still confused as to why this is necessary

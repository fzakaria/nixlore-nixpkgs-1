From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 10 Feb 2025 20:48:37 +0000
Message-ID: <375328.rc1949867445@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1923299795@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1923299795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1949867445
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    url = "https://codeberg.org/xrsh/xrsh.git";
> +    rev = "12f84e4cf72bf1e1268a6a4120594a825a8f66a7";
> +    sha256 = "sha256-0MBBlqL2TWgN94ErI2Joub0Aub5XBxGWXILPDAfiNpc=";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases

> When overriding a phase, for example `installPhase`, it is important to start with `runHook preInstall` and end it with `runHook postInstall`, otherwise `preInstall` and `postInstall` will not be run. Even if you don’t use them directly, it is good practice to do so anyways for downstream users who would want to add a `postInstall` by overriding your derivation.

From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] committed: init at 1.0.20
Date: Wed, 08 May 2024 11:45:18 +0000
Message-ID: <305037.rc1593896141@nixpkgs.nixlore.dev>
In-Reply-To: <305037.rc1590861232@nixpkgs.nixlore.dev>
References: <305037@nixpkgs.nixlore.dev> <305037.rc1590861232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305037#discussion_r1593896141
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +  cargoHash = "sha256-AmAEGVWq6KxLtiHDGIFVcoP1Wck8z+P9mnDy0SSSJNM=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = committed; };
> +    updateScript = nix-update-script { };

My opinion is to leave out optional clutter if the package can be updated with a plain `src` update anyway.

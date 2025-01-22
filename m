From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Wed, 22 Jan 2025 16:20:02 +0000
Message-ID: <357313.rc1925606298@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1923805096@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1923805096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1925606298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    cp --no-preserve=mode ${./Cargo.lock} Cargo.lock
> +  '';

https://github.com/NixOS/nixpkgs/blob/e6914ee14cc9ef2221e9ac323c59cab1ae029684/pkgs/by-name/po/popsicle/package.nix#L25-L28
https://github.com/NixOS/nixpkgs/blob/e6914ee14cc9ef2221e9ac323c59cab1ae029684/pkgs/by-name/po/popsicle/package.nix#L34-L35

That should work and avoid committing the cargo.lock file.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Tue, 21 Jan 2025 14:13:43 +0000
Message-ID: <357313.rc1923805096@nixpkgs.nixlore.dev>
In-Reply-To: <357313.patch.8f96962c9d2b@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.patch.8f96962c9d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1923805096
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

Can we use cargoVendor instead?

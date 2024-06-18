From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deltalake: init at 0.18.1
Date: Tue, 18 Jun 2024 15:05:35 +0000
Message-ID: <320485.rc1644627347@nixpkgs.nixlore.dev>
In-Reply-To: <320485.patch.80c2b2b90247@nixpkgs.nixlore.dev>
References: <320485@nixpkgs.nixlore.dev> <320485.patch.80c2b2b90247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320485#discussion_r1644627347
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  postPatch = ''
> +    # No Cargo.lock file in source
> +    ln -s ${./Cargo.lock} Cargo.lock
> + '';
> +
> + cargoDeps = rustPlatform.importCargoLock {
> +   lockFile = ./Cargo.lock;

Could we just use `rustPlatform.fetchCargoTarball` (Since we don't need git hash)?

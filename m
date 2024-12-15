From: "NewDawn0" <NewDawn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sun, 15 Dec 2024 02:13:29 +0000
Message-ID: <364975.rc1885459457@nixpkgs.nixlore.dev>
In-Reply-To: <364975.rc1885070850@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.rc1885070850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885459457
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirstack/package.nix b/pkgs/by-name/di/dirstack/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    license = licenses.mit;
> +  };
> +  pkg = rustPlatform.buildRustPackage {
> +    inherit meta src;
> +    pname = "dirStack";
> +    version = "1.0.0";
> +    propagatedBuildInputs = [ fzf ];
> +    cargoLock.lockFile = "${src}/Cargo.lock";

I figured If I updated the package, I would have to update less since it would use the new `Cargo.Lock` from the `${src}` and would thereby only have to update the `Cargo.lock`. Please let me know I should change it to use `cargoHash` instead of `lockFile`

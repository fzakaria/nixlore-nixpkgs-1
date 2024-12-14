From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sat, 14 Dec 2024 13:56:35 +0000
Message-ID: <364975.rc1885070850@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885070850
X-GitHub-Login: pluiedev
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

Why is this necessary? (Set cargoHash instead)

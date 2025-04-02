From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Wed, 02 Apr 2025 06:45:01 +0000
Message-ID: <395147.rc2024169147@nixpkgs.nixlore.dev>
In-Reply-To: <395147.rc2023158367@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev> <395147.rc2023158367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#discussion_r2024169147
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -35,9 +35,6 @@ in
>    name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
>    hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
>    nativeBuildInputs ? [ ],
> -  # This is mostly for breaking infinite recursion where dependencies
> -  # of nix-prefetch-git use fetchCargoVendor.
> -  allowGitDependencies ? true,

Oh yeah, true, it takes `...`, so we should be good.

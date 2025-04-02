From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Wed, 02 Apr 2025 06:43:44 +0000
Message-ID: <395147.rc2024167733@nixpkgs.nixlore.dev>
In-Reply-To: <395147.rc2023158367@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev> <395147.rc2023158367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#discussion_r2024167733
X-GitHub-Login: TomaSajt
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

It shouldn't blow it up: this attr will just be a NOOP.
(We don't have to have it explicitly be destructured from the function input attrset)

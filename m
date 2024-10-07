From: "apoelstra" <apoelstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: add missing CARGO_PKG env variables
Date: Mon, 07 Oct 2024 00:06:26 +0000
Message-ID: <274440.rc1789312690@nixpkgs.nixlore.dev>
In-Reply-To: <274440.rc1789232201@nixpkgs.nixlore.dev>
References: <274440@nixpkgs.nixlore.dev> <274440.rc1789232201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274440#discussion_r1789312690
X-GitHub-Login: apoelstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -147,6 +154,11 @@ in ''
>    export CARGO_PKG_VERSION_PATCH=${lib.elemAt version 2}
>    export CARGO_PKG_VERSION_PRE="${versionPre}"
>    export CARGO_PKG_HOMEPAGE="${crateHomepage}"
> +  export CARGO_PKG_LICENSE="${crateLicense}"
> +  export CARGO_PKG_LICENSE_FILE="${crateLicenseFile}"
> +  export CARGO_PKG_README="${crateReadme}"
> +  export CARGO_PKG_REPOSITORY="${crateRepository}"
> +  export CARGO_PKG_RUST_VERSION="${crateRustVersion}"

Even if I weren't 9 months late on this, I think this is crate2nix's problem, not buildRustCrate's problem.

Users of crate2nix can override this, assuming they know their MSRV and have it in a `msrv` variable, by doing

```nix
buildRustCrateForPkgs = pkgs: crate: pkgs.buildRustCrate (crate // { rust-version = msrv; })
```

which is a little ugly but arguably cleaner than the previous workaround (using `crate.override.preUnpack` to set the environment variables directly).

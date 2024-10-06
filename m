From: "apoelstra" <apoelstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: add missing CARGO_PKG env variables
Date: Sun, 06 Oct 2024 20:07:01 +0000
Message-ID: <274440.rc1789232201@nixpkgs.nixlore.dev>
In-Reply-To: <274440.patch.34ad6be1cd23@nixpkgs.nixlore.dev>
References: <274440@nixpkgs.nixlore.dev> <274440.patch.34ad6be1cd23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274440#discussion_r1789232201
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

This unconditionally overrides the environment variable with an empty string in the case that `crate.rust-version` is unset. This is not set anywhere in nixpkgs or in crate2nix. Therefore this just clobbers the environment variable, breaking code that used to work before this change.

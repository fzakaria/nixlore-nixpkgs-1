From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustPlatform.fetchCargoTarball: support pname+version
Date: Thu, 05 Sep 2024 15:45:54 +0000
Message-ID: <332975.rc1745789326@nixpkgs.nixlore.dev>
In-Reply-To: <332975.patch.3207bc223748@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev> <332975.patch.3207bc223748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975#discussion_r1745789326
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -1,116 +1,150 @@
> [...]
> +          echo
> +          echo "ERROR: The Cargo.lock file doesn't exist"
> +          echo
> +          echo "Cargo.lock is needed to make sure that cargoHash/cargoSha256 doesn't change"
> +          echo "when the registry is updated."
> +          echo
> +
> +          exit 1

In Nix files, I do like my shell to have two-space indent. `.editorconfig` says four, but @emilazy and I might connive to effect a two-space-coup on shell.

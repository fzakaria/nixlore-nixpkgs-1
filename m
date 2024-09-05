From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustPlatform.fetchCargoTarball: support pname+version
Date: Thu, 05 Sep 2024 16:28:40 +0000
Message-ID: <332975.rc1745847830@nixpkgs.nixlore.dev>
In-Reply-To: <332975.rc1745789326@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev> <332975.rc1745789326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975#discussion_r1745847830
X-GitHub-Login: eclairevoyant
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

If you hide whitespace (https://github.com/NixOS/nixpkgs/pull/332975/files?diff=unified&w=1) you'll see I didn't substantively touch these lines at all. These lines are indented in the diff, but only by the same amount that the surroundings are indented (and was done by `nixfmt`, not manually).

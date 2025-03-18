From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Tue, 18 Mar 2025 00:15:31 +0000
Message-ID: <329928.rc1999891876@nixpkgs.nixlore.dev>
In-Reply-To: <329928.rc1999879274@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.rc1999879274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r1999891876
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdp/package.nix b/pkgs/by-name/rd/rdp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "urschrei";
> +    repo = "rdp";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-DqkifIzctC/f6as/X/+njb2aCFmf4yB1Nj/LMh2IQSY=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;

> Per the instructions in the [Cargo Book](https://doc.rust-lang.org/cargo/guide/cargo-toml-vs-cargo-lock.html) best practices guide, Rust applications should always commit the Cargo.lock file in git to ensure a reproducible build. However, a few packages do not, and Nix depends on this file, so if it is missing you can use cargoPatches to apply it in the patchPhase. Consider sending a PR upstream with a note to the maintainer describing why it's important to include in the application.

You could add the Cargo.lock in a pull request to the repository, then use `cargoPatches` to apply a patch fetched via `fetchpatch`.

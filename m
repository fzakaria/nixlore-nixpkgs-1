From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rinf_cli: init at 8.8.1
Date: Mon, 01 Sep 2025 14:30:01 +0000
Message-ID: <413223.rc2314117921@nixpkgs.nixlore.dev>
In-Reply-To: <413223.patch.1b2fc5d998bd@nixpkgs.nixlore.dev>
References: <413223@nixpkgs.nixlore.dev> <413223.patch.1b2fc5d998bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413223#discussion_r2314117921
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  rustPlatform,
> +  fetchCrate,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rinf_cli";
> +  version = "8.7.2";
> +
> +  src = fetchCrate {

It might be worth asking upstream to commit `Cargo.Lock` per the instructions of the [Cargo Book](https://doc.rust-lang.org/cargo/guide/cargo-toml-vs-cargo-lock.html) and fetching from GitHub instead, but if they're unresponsive, this isn't blocking.

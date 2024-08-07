From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustPlatform.fetchCargoTarball: support pname+version
Date: Wed, 07 Aug 2024 11:09:46 +0000
Message-ID: <332975.rc1706818136@nixpkgs.nixlore.dev>
In-Reply-To: <332975.patch.3207bc223748@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev> <332975.patch.3207bc223748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975#discussion_r1706818136
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -1,116 +1,149 @@
> [...]
> -  impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_CRATES_INDEX" ];
> -} // (builtins.removeAttrs args [
> -  "name" "sha256" "cargoUpdateHook" "nativeBuildInputs"
> -]))
> +{
> +  pname ? null,
> +  version ? null,
> +  name ? if args ? pname && args ? version then "${pname}-${version}" else "cargo-deps",

It seems bad to `inherit pname version;` if the resulting derivation name is going to have no distinction from the final output of the build that uses the dependencies?

Maybe if `pname` and `version` are supplied, `name` should be something like `"${pname}-cargo-deps-${version}"`.

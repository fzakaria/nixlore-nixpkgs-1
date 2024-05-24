From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Fri, 24 May 2024 00:56:13 +0000
Message-ID: <313490.rc1612524128@nixpkgs.nixlore.dev>
In-Reply-To: <313490.rc1608963242@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.rc1608963242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1612524128
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "sequoia-wot";
> +    rev = "v${version}";
> +    hash = "sha256-qSf2uESsMGUEvAiRefpwxHKyizbq5Sst3SpjKaMIWTQ=";
> +  };
> +
> +  cargoPatches = [
> +    ./01-cargo-lock.patch
> +    ./02-cargo-toml.patch

You may have noticed that there's one line in `packages.nix`: `buildFeatures = [ "sequoia-openpgp/default" ];`
Without this feature, the build would failed with error below:
```log
sequoia-wot> error: failed to run custom build command for `sequoia-openpgp v1.19.0`
sequoia-wot> Caused by:
sequoia-wot>   process didn't exit successfully: `/build/source/target/release/build/sequoia-openpgp-81b84cfda6136cb6/build-script-build` (exit status: 1)
sequoia-wot>   --- stderr
sequoia-wot>   No cryptographic backend selected.
sequoia-wot>   Sequoia requires a cryptographic backend.  This backend is selected at compile
sequoia-wot>   time using feature flags.
sequoia-wot>   See https://crates.io/crates/sequoia-openpgp#crypto-backends
sequoia-wot> warning: build failed, waiting for other jobs to finish...
```
That means that we are required to choose a cryptographic backend manually and explicitly, they don't provide a defalt backend.

In their [README](https://gitlab.com/sequoia-pgp/sequoia/-/tree/main/openpgp?ref_type=heads#crypto-backends) is documented that, the `openpgp` provides some cryptographic backend, the `default` backend is nettle. Notice that the `default` is just named default, it's not truly the default backend the should be enabled by default. 

It is obvious that, the `sequoia-wot` deliberately set the feature `openpgp/default` backend not enabled by default, but force user —— or package maintainer to choose a backend. So I guess they won't accept the patch.

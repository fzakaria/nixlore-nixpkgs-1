From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Wed, 22 May 2024 21:37:57 +0000
Message-ID: <313490.rc1610681379@nixpkgs.nixlore.dev>
In-Reply-To: <313490.rc1608963242@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.rc1608963242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1610681379
X-GitHub-Login: doronbehar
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

> Because building the cli requires additional features `sequoia-openpgp/default`, this feature requires a series of packages that do not exist in `Cargo.lock`. Therefore, `Cargo.lock` needs to be patched to introduce additional packages so that nix can add them to the vendor. And if `Cargo.toml` is not patched, it will fail because the package is out of date and needs to be updated.
> 
> Frankly, I have no idea what the best practices are for handling this situation, so if you could enlighten me I'd be all ears.

@Cryolitia I'm a bit bothered by these, because I worry it will create a maintenance headache in future releases. Could we maybe write an issue to upstream about this? I'm not sure I will be able to do it myself and explain it best for their point of view. Other then that, the PR looks ready. Let's give them a few days to respond and we'll decide afterwards.

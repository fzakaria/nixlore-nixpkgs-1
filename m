From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Wed, 22 May 2024 21:54:05 +0000
Message-ID: <313490.rc1610712214@nixpkgs.nixlore.dev>
In-Reply-To: <313490.rc1608963242@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.rc1608963242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1610712214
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

> @Cryolitia I'm a bit bothered by these, because I worry it will create a maintenance headache in future releases. Could we maybe write an issue to upstream about this? I'm not sure I will be able to do it myself and explain it best for their point of view. Other then that, the PR looks ready. Let's give them a few days to respond and we'll decide afterwards.

I think it's more a nixpkgs's problem, we should figure out a way to vendor all build-time dependency packages, not only default in `cargo.lock`. I wonder if it not happed before in nixpkgs, I think it should be more common.

From an upstream perspective, it is true that the default backend should not be set and users should be reminded to make their own choices. Therefore, whether some packages are recorded by Cargo.lock is beyond the control of the upstream but cargo.

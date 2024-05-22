From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Wed, 22 May 2024 13:19:33 +0000
Message-ID: <313490.rc1609940984@nixpkgs.nixlore.dev>
In-Reply-To: <313490.rc1609851266@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.rc1609851266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1609940984
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ./02-cargo-toml.patch
> +  ];
> +
> +  cargoHash = "sha256-ZPVvRulCXG81eTuL2oettUrrFWEmZk8VzD9YB+P+wVc=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustPlatform.bindgenHook

> So did you manage to use this env var to find the man pages and shell completion files?

cargo only set it during building, we can't get it. Upstream https://github.com/rust-lang/cargo/issues/9661 has discussed it a lot. It's now not a reasonable solution for me.

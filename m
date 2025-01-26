From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacon: 3.8.0 -> 3.9.0
Date: Sun, 26 Jan 2025 17:32:38 +0000
Message-ID: <377037.rc1929827153@nixpkgs.nixlore.dev>
In-Reply-To: <377037.patch.ac0247e7199c@nixpkgs.nixlore.dev>
References: <377037@nixpkgs.nixlore.dev> <377037.patch.ac0247e7199c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377037#discussion_r1929827153
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bacon/package.nix b/pkgs/by-name/ba/bacon/package.nix
> @@ -1,23 +1,38 @@
> [...]
> +  ];
> +
> +  buildInputs =
> +    lib.optionals stdenv.hostPlatform.isLinux [
> +      alsa-lib
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      rustPlatform.bindgenHook

Maybe add a comment that bindgenHook is platform-guarded because it's only needed by coreaudio-sys, a darwin-specific crate

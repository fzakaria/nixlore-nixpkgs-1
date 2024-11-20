From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockstream-electrs: init at 0.4.1-unstable-2024-11-25
Date: Wed, 20 Nov 2024 20:22:59 +0000
Message-ID: <318195.rc1850936235@nixpkgs.nixlore.dev>
In-Reply-To: <318195.rc1849797065@nixpkgs.nixlore.dev>
References: <318195@nixpkgs.nixlore.dev> <318195.rc1849797065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318195#discussion_r1850936235
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  nativeBuildInputs = [
> +    # Needed for librocksdb-sys
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];

Good catch, removed this

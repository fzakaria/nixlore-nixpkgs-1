From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockstream-electrs: init at 0.4.1-unstable-2024-11-25
Date: Wed, 20 Nov 2024 08:03:47 +0000
Message-ID: <318195.rc1849797065@nixpkgs.nixlore.dev>
In-Reply-To: <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
References: <318195@nixpkgs.nixlore.dev> <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318195#discussion_r1849797065
X-GitHub-Login: FliegendeWurst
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

I am not sure these are need anymore.
